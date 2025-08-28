#include "stdio.h"

FILE *f;
unsigned char buffer[8192*8192];
unsigned short header[0x36/2];
unsigned char palette[0x400];
unsigned short nextPalette[0x100];

unsigned char filename[512];

unsigned char tiles[262144*256];
unsigned short map[1024*1024];

int width = 0;
int height = 0;
int numtiles = 0;
int tilexsize = 16;
int tileysize = 16;
int tilesize = 16*16;
int tilerpt = 0;
int map8bit = 0;
int nomap = 0;
int dobitmap = 0;
int dospr = 0;
int banks16k = 0;
int nopal = 0;

int x,y,xx,yy,i,j,k,l,t;

char *ptr;

char nxbext[]={'n','x','b',0};
char nxiext[]={'n','x','i',0};
char *ext=nxbext;

int getNumber()
{
	int val=0;
	while(ptr[0]>='0' && ptr[0]<='9')
	{
		val=val*10+(ptr[0]-'0');
		ptr++;
	}
	if( (ptr[0]==',') || (ptr[0]==9) || (ptr[0]==32) || (ptr[0]==13) || (ptr[0]==0) ) return val;
	return 0;
}

unsigned char convert8BitTo3Bits(unsigned char v)
{
	int ret=v;//+16;
	if(ret>255) ret=255;
	ret = ret >>5;
	return ret;
}

int main(int c,char **s)
{
	while(c>2)
	{
		if(!strcmp(s[c-1],"16k") || !strcmp(s[c-1],"16K"))
		{
			banks16k=1;
		}
		else if(!strcmp(s[c-1],"spr") || !strcmp(s[c-1],"SPR"))
		{
			nomap=1;
			tilexsize=16;
			tileysize=16;
			tilesize=tilexsize*tileysize;
			tilerpt=0;
			dospr=1;
		}
		else if(!strcmp(s[c-1],"nomap") || !strcmp(s[c-1],"NOMAP"))
		{
			nomap=1;
		}
		else if(!strcmp(s[c-1],"nopal") || !strcmp(s[c-1],"NOPAL"))
		{
			nopal=1;
		}
		else if(!strcmp(s[c-1],"bitmap") || !strcmp(s[c-1],"BITMAP") || !strcmp(s[c-1],"b") || !strcmp(s[c-1],"B"))
		{
			dobitmap=1;
			nomap=1;
		}
		else if( (s[c-1][0]=='s') || (s[c-1][0]=='S'))
		{
			ptr=&s[c-1][1];
			int i=getNumber();
			if(i>0)
			{
				tilexsize=i;
				tileysize=i;
				if(ptr[0]==',')
				{
					ptr++;
					i=getNumber();
					if (i>0)
					{
						tileysize=i;
					}
				}
				tilesize=tilexsize*tileysize;
				printf("Tilesize = %d x %d\n",tilexsize,tileysize);
			}
		}
		else if(!strcmp(s[c-1],"r") || !strcmp(s[c-1],"R") || !strcmp(s[c-1],"r1") || !strcmp(s[c-1],"R1"))
		{
			tilerpt=1;
		}
		else if(!strcmp(s[c-1],"r0") || !strcmp(s[c-1],"R0"))
		{
			tilerpt=0;
		}
		else if(!strcmp(s[c-1],"m8") || !strcmp(s[c-1],"m8"))
		{
			map8bit=1;
		}
		else if(!strcmp(s[c-1],"m16") || !strcmp(s[c-1],"m16"))
		{
			map8bit=0;
		}
		else
		{
			printf("Unknown option %s\n",s[c-1]);
			return(-1);
		}
		c--;
	}
	if(c!=2)
	{
		printf("NextGrab usage :- NextGrab filename\n");
		return(0);
	}
	sprintf(filename,"%s.bmp",s[1]);
	f = fopen(filename,"rb");
	if(f==NULL)
	{
		printf("Can't open file %s\n",filename);
		return(-1);
	}
	fread(header,0x36,1,f);
	fread(palette,0x400,1,f);
	for(i=0;i<256;i++)
	{
		nextPalette[i]=((convert8BitTo3Bits(palette[i*4+0])>>2&1)<<8)+(convert8BitTo3Bits(palette[i*4+0])>>1)+(convert8BitTo3Bits(palette[i*4+1])<<2)+(convert8BitTo3Bits(palette[i*4+2])<<5);
	}
	i=header[5];
	fseek(f,(long int)i,SEEK_SET);
	width=header[9];
	height=header[11];
	if(header[12]&0x8000)
	{
		height=-height;
	}
	if((width*height)>sizeof(buffer))
	{
		printf("Image either too large or not a valid 8bit BMP max size 67108864 (64MB) pixels\n");
		fclose(f);
		return(-1);
	}
	for(y=0;y<height;y++)
	{
		if(header[12]&0x8000)
			fread(&buffer[y*width],width,1,f);
		else
			fread(&buffer[((height-1)-y)*width],width,1,f);
	}
	fclose(f);
	
	if(dobitmap)
	{
		tilexsize=width;
		tileysize=height;
		tilesize=tilexsize*tileysize;
		numtiles=1;
		nomap=1;
		for(i=0;i<tilesize;i++)
		{
			tiles[i]=buffer[i];
		}
//		sprintf(filename,"%s.nxi",s[1]);
//		f=fopen(filename,"wb");
//		if(f==NULL)
//		{
//			printf("Can't create %s\n",filename);
//			return(-1);
//		}
//		fwrite(buffer,height,width,f);
//		fclose(f);
	}
	else
	{
		for(y=0;y<height/tileysize;y++)
		{
			for(x=0;x<width/tilexsize;x++)
			{
				for(yy=0;yy<tileysize;yy++)
				{
					for(xx=0;xx<tilexsize;xx++)
					{
						tiles[numtiles*(tileysize*tilexsize)+yy*tilexsize+xx]=buffer[(y*tileysize+yy)*width+(x*tilexsize+xx)];
					}
				}
				t=numtiles;
				k=0;
				if(tilerpt)
				{
					for(i=0;i<numtiles;i++)
					{
						k=1;
						for(j=0;j<(tileysize*tilexsize);j++)
						{
							if(tiles[i*(tileysize*tilexsize)+j]!=tiles[numtiles*(tileysize*tilexsize)+j]) k=0;
						}
						if(k==1)
						{
							t=i;
							i=numtiles;
						}
					}
				}
				if(k==0)
				{
					numtiles++;
				}
				map[y*width/tilexsize+x]=t;
			}
		}
	}

	if(!nopal)
	{
		sprintf(filename,"%s.nxp",s[1]);
		f=fopen(filename,"wb");
		if(f==NULL)
		{
			printf("Can't create %s\n",filename);
			return(-1);
		}
		fwrite(nextPalette,256*2,1,f);
		fclose(f);
	}

	if(!nomap)
	{
		printf("map size %d,%d\n",width/tilexsize,height/tileysize);
		sprintf(filename,"%s.nxm",s[1]);
		f=fopen(filename,"wb");
		if(f==NULL)
		{
			printf("Can't create %s\n",filename);
			return(-1);
		}
		for(y=0;y<height/tileysize;y++)
		{
			for(x=0;x<width/tilexsize;x++)
			{
				fwrite(&map[y*(width/tilexsize)+x],map8bit!=0?1:2,1,f);
			}
		}
		fclose(f);
	}

	if(dobitmap)
	{
		printf("Bitmap width = %d, height = %d\n",width,height);
		ext=nxiext;
	}
	else if(dospr)
	{
		printf("num sprites = %d\n",numtiles);
	}
	else
	{
		printf("num tiles = %d\n",numtiles);
		ext=nxbext;
	}

	if(banks16k)
	{
		int banknum=0;
		int i=numtiles*tileysize*tilexsize;
		while(i>0)
		{
			int l=i;
			if(l>16384) l=16384;
			i=i-l;
			if(dospr)
			{
				sprintf(filename,"%s_%d.spr",s[1],banknum);
				printf("saving = %s\n",filename);
			}
			else
			{
				sprintf(filename,"%s_%d.%s",s[1],banknum,ext);
				printf("saving = %s\n",filename);
			}
			f=fopen(filename,"wb");
			if(f==NULL)
			{
				printf("Can't create %s\n",filename);
				return(-1);
			}
			fwrite(&tiles[banknum*16384],l,1,f);
			fclose(f);
			banknum++;
		}
	}
	else
	{
		if(dospr)
		{
			printf("num sprites = %d\n",numtiles);
			sprintf(filename,"%s.spr",s[1]);
		}
		else
		{
			printf("num tiles = %d\n",numtiles);
			sprintf(filename,"%s.%s",s[1],ext);
		}
		f=fopen(filename,"wb");
		if(f==NULL)
		{
			printf("Can't create %s\n",filename);
			return(-1);
		}
		fwrite(tiles,numtiles,tileysize*tilexsize,f);
		fclose(f);
	}
	return(0);
}
