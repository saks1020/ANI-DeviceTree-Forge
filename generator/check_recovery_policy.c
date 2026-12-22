#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <sepol/policydb/services.h>
int main(int argc,char **argv){
 if(argc!=2)return 2;
 FILE *f=fopen(argv[1],"rb");if(!f)return 3;
 fseek(f,0,SEEK_END);size_t n=ftell(f);rewind(f);void *buf=malloc(n);if(fread(buf,1,n,f)!=n)return 4;fclose(f);
 if(sepol_load_policy(buf,n)<0){puts("policy load failed");return 5;}
 sepol_security_id_t a,b;sepol_security_class_t c;sepol_access_vector_t p;struct sepol_av_decision av;
 const char *as="u:r:adbd:s0",*bs="u:r:shell:s0";
 if(sepol_context_to_sid(as,strlen(as)+1,&a)||sepol_context_to_sid(bs,strlen(bs)+1,&b)||sepol_string_to_security_class("process",&c)){puts("context failed");return 6;}
 if(sepol_string_to_av_perm(c,"setcurrent",&p)||sepol_compute_av(a,a,c,p,&av))return 7;
 printf("adbd self setcurrent: %s\n",(av.allowed&p)==p?"ALLOW":"DENY");
 if(sepol_string_to_av_perm(c,"dyntransition",&p)||sepol_compute_av(a,b,c,p,&av))return 8;
 printf("adbd shell dyntransition: %s\n",(av.allowed&p)==p?"ALLOW":"DENY");
 return 0;
}
