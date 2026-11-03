
_test_nice:     file format elf32-i386


Disassembly of section .text:

00000000 <main>:
        else                        //parent
            wait();
}

int main(int argc, char **argv)
{
   0:	8d 4c 24 04          	lea    0x4(%esp),%ecx
   4:	83 e4 f0             	and    $0xfffffff0,%esp
   7:	ff 71 fc             	push   -0x4(%ecx)
   a:	55                   	push   %ebp
   b:	89 e5                	mov    %esp,%ebp
   d:	51                   	push   %ecx
   e:	83 ec 0c             	sub    $0xc,%esp
        printf(1, "=== TEST START ===\n");
  11:	68 b2 0a 00 00       	push   $0xab2
  16:	6a 01                	push   $0x1
  18:	e8 43 06 00 00       	call   660 <printf>
        test_nice();
  1d:	e8 1e 00 00 00       	call   40 <test_nice>
        printf(1, "=== TEST   END ===\n");
  22:	58                   	pop    %eax
  23:	5a                   	pop    %edx
  24:	68 c6 0a 00 00       	push   $0xac6
  29:	6a 01                	push   $0x1
  2b:	e8 30 06 00 00       	call   660 <printf>

        exit();
  30:	e8 be 04 00 00       	call   4f3 <exit>
  35:	66 90                	xchg   %ax,%ax
  37:	66 90                	xchg   %ax,%ax
  39:	66 90                	xchg   %ax,%ax
  3b:	66 90                	xchg   %ax,%ax
  3d:	66 90                	xchg   %ax,%ax
  3f:	90                   	nop

00000040 <test_nice>:
{
  40:	55                   	push   %ebp
  41:	89 e5                	mov    %esp,%ebp
  43:	53                   	push   %ebx
  44:	83 ec 0c             	sub    $0xc,%esp
    printf(1, "case 1. get nice value of init process: ");
  47:	68 88 09 00 00       	push   $0x988
  4c:	6a 01                	push   $0x1
  4e:	e8 0d 06 00 00       	call   660 <printf>
        if (getnice(1) == 5)  
  53:	c7 04 24 01 00 00 00 	movl   $0x1,(%esp)
  5a:	e8 34 05 00 00       	call   593 <getnice>
  5f:	83 c4 10             	add    $0x10,%esp
  62:	83 f8 05             	cmp    $0x5,%eax
  65:	0f 84 f5 01 00 00    	je     260 <test_nice+0x220>
            printf(1, "WRONG\n");
  6b:	83 ec 08             	sub    $0x8,%esp
  6e:	68 ab 0a 00 00       	push   $0xaab
  73:	6a 01                	push   $0x1
  75:	e8 e6 05 00 00       	call   660 <printf>
  7a:	83 c4 10             	add    $0x10,%esp
        printf(1, "case 2. get nice value of non-existing process: ");
  7d:	83 ec 08             	sub    $0x8,%esp
  80:	68 b4 09 00 00       	push   $0x9b4
  85:	6a 01                	push   $0x1
  87:	e8 d4 05 00 00       	call   660 <printf>
        if (getnice(100) == -1) 
  8c:	c7 04 24 64 00 00 00 	movl   $0x64,(%esp)
  93:	e8 fb 04 00 00       	call   593 <getnice>
  98:	83 c4 10             	add    $0x10,%esp
  9b:	83 f8 ff             	cmp    $0xffffffff,%eax
  9e:	0f 84 9c 01 00 00    	je     240 <test_nice+0x200>
            printf(1, "WRONG\n");
  a4:	83 ec 08             	sub    $0x8,%esp
  a7:	68 ab 0a 00 00       	push   $0xaab
  ac:	6a 01                	push   $0x1
  ae:	e8 ad 05 00 00       	call   660 <printf>
  b3:	83 c4 10             	add    $0x10,%esp
        printf(1, "case 3. set nice value of current process: ");
  b6:	83 ec 08             	sub    $0x8,%esp
  b9:	68 e8 09 00 00       	push   $0x9e8
  be:	6a 01                	push   $0x1
  c0:	e8 9b 05 00 00       	call   660 <printf>
        pid = getpid();
  c5:	e8 a9 04 00 00       	call   573 <getpid>
  ca:	89 c3                	mov    %eax,%ebx
        setnice(pid, 3); 
  cc:	58                   	pop    %eax
  cd:	5a                   	pop    %edx
  ce:	6a 03                	push   $0x3
  d0:	53                   	push   %ebx
  d1:	e8 c5 04 00 00       	call   59b <setnice>
        if (getnice(pid) == 3)  
  d6:	89 1c 24             	mov    %ebx,(%esp)
  d9:	e8 b5 04 00 00       	call   593 <getnice>
  de:	83 c4 10             	add    $0x10,%esp
  e1:	83 f8 03             	cmp    $0x3,%eax
  e4:	0f 84 36 01 00 00    	je     220 <test_nice+0x1e0>
            printf(1, "WRONG\n");
  ea:	83 ec 08             	sub    $0x8,%esp
  ed:	68 ab 0a 00 00       	push   $0xaab
  f2:	6a 01                	push   $0x1
  f4:	e8 67 05 00 00       	call   660 <printf>
  f9:	83 c4 10             	add    $0x10,%esp
        printf(1, "case 4. set nice value of non-existing process: ");
  fc:	83 ec 08             	sub    $0x8,%esp
  ff:	68 14 0a 00 00       	push   $0xa14
 104:	6a 01                	push   $0x1
 106:	e8 55 05 00 00       	call   660 <printf>
        if (setnice(100, 3) == -1) 
 10b:	59                   	pop    %ecx
 10c:	58                   	pop    %eax
 10d:	6a 03                	push   $0x3
 10f:	6a 64                	push   $0x64
 111:	e8 85 04 00 00       	call   59b <setnice>
 116:	83 c4 10             	add    $0x10,%esp
 119:	83 f8 ff             	cmp    $0xffffffff,%eax
 11c:	0f 84 de 00 00 00    	je     200 <test_nice+0x1c0>
            printf(1, "WRONG\n");
 122:	83 ec 08             	sub    $0x8,%esp
 125:	68 ab 0a 00 00       	push   $0xaab
 12a:	6a 01                	push   $0x1
 12c:	e8 2f 05 00 00       	call   660 <printf>
 131:	83 c4 10             	add    $0x10,%esp
        printf(1, "case 5. set wrong nice value of current process: ");
 134:	83 ec 08             	sub    $0x8,%esp
 137:	68 48 0a 00 00       	push   $0xa48
 13c:	6a 01                	push   $0x1
 13e:	e8 1d 05 00 00       	call   660 <printf>
        if (setnice(pid, -1) == -1 && setnice(pid, 31) == -1) 
 143:	58                   	pop    %eax
 144:	5a                   	pop    %edx
 145:	6a ff                	push   $0xffffffff
 147:	53                   	push   %ebx
 148:	e8 4e 04 00 00       	call   59b <setnice>
 14d:	83 c4 10             	add    $0x10,%esp
 150:	83 f8 ff             	cmp    $0xffffffff,%eax
 153:	74 7b                	je     1d0 <test_nice+0x190>
            printf(1, "WRONG\n");
 155:	83 ec 08             	sub    $0x8,%esp
 158:	68 ab 0a 00 00       	push   $0xaab
 15d:	6a 01                	push   $0x1
 15f:	e8 fc 04 00 00       	call   660 <printf>
 164:	83 c4 10             	add    $0x10,%esp
        printf(1, "case 6. get nice value of forked process: ");
 167:	83 ec 08             	sub    $0x8,%esp
 16a:	68 7c 0a 00 00       	push   $0xa7c
 16f:	6a 01                	push   $0x1
 171:	e8 ea 04 00 00       	call   660 <printf>
        nice = getnice(pid);
 176:	89 1c 24             	mov    %ebx,(%esp)
 179:	e8 15 04 00 00       	call   593 <getnice>
 17e:	89 c3                	mov    %eax,%ebx
        pid = fork();
 180:	e8 66 03 00 00       	call   4eb <fork>
        if (pid == 0) { //child
 185:	83 c4 10             	add    $0x10,%esp
 188:	85 c0                	test   %eax,%eax
 18a:	75 34                	jne    1c0 <test_nice+0x180>
            if (getnice(getpid()) == nice) { 
 18c:	e8 e2 03 00 00       	call   573 <getpid>
 191:	83 ec 0c             	sub    $0xc,%esp
 194:	50                   	push   %eax
 195:	e8 f9 03 00 00       	call   593 <getnice>
 19a:	83 c4 10             	add    $0x10,%esp
 19d:	39 d8                	cmp    %ebx,%eax
 19f:	0f 84 db 00 00 00    	je     280 <test_nice+0x240>
                printf(1, "WRONG\n");
 1a5:	83 ec 08             	sub    $0x8,%esp
 1a8:	68 ab 0a 00 00       	push   $0xaab
 1ad:	6a 01                	push   $0x1
 1af:	e8 ac 04 00 00       	call   660 <printf>
                exit();
 1b4:	e8 3a 03 00 00       	call   4f3 <exit>
 1b9:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
}
 1c0:	8b 5d fc             	mov    -0x4(%ebp),%ebx
 1c3:	c9                   	leave  
            wait();
 1c4:	e9 32 03 00 00       	jmp    4fb <wait>
 1c9:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
        if (setnice(pid, -1) == -1 && setnice(pid, 31) == -1) 
 1d0:	83 ec 08             	sub    $0x8,%esp
 1d3:	6a 1f                	push   $0x1f
 1d5:	53                   	push   %ebx
 1d6:	e8 c0 03 00 00       	call   59b <setnice>
 1db:	83 c4 10             	add    $0x10,%esp
 1de:	83 f8 ff             	cmp    $0xffffffff,%eax
 1e1:	0f 85 6e ff ff ff    	jne    155 <test_nice+0x115>
            printf(1, "OK\n");
 1e7:	83 ec 08             	sub    $0x8,%esp
 1ea:	68 a7 0a 00 00       	push   $0xaa7
 1ef:	6a 01                	push   $0x1
 1f1:	e8 6a 04 00 00       	call   660 <printf>
 1f6:	83 c4 10             	add    $0x10,%esp
 1f9:	e9 69 ff ff ff       	jmp    167 <test_nice+0x127>
 1fe:	66 90                	xchg   %ax,%ax
            printf(1, "OK\n");
 200:	83 ec 08             	sub    $0x8,%esp
 203:	68 a7 0a 00 00       	push   $0xaa7
 208:	6a 01                	push   $0x1
 20a:	e8 51 04 00 00       	call   660 <printf>
 20f:	83 c4 10             	add    $0x10,%esp
 212:	e9 1d ff ff ff       	jmp    134 <test_nice+0xf4>
 217:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
 21e:	66 90                	xchg   %ax,%ax
            printf(1, "OK\n");
 220:	83 ec 08             	sub    $0x8,%esp
 223:	68 a7 0a 00 00       	push   $0xaa7
 228:	6a 01                	push   $0x1
 22a:	e8 31 04 00 00       	call   660 <printf>
 22f:	83 c4 10             	add    $0x10,%esp
 232:	e9 c5 fe ff ff       	jmp    fc <test_nice+0xbc>
 237:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
 23e:	66 90                	xchg   %ax,%ax
            printf(1, "OK\n");
 240:	83 ec 08             	sub    $0x8,%esp
 243:	68 a7 0a 00 00       	push   $0xaa7
 248:	6a 01                	push   $0x1
 24a:	e8 11 04 00 00       	call   660 <printf>
 24f:	83 c4 10             	add    $0x10,%esp
 252:	e9 5f fe ff ff       	jmp    b6 <test_nice+0x76>
 257:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
 25e:	66 90                	xchg   %ax,%ax
            printf(1, "OK\n");
 260:	83 ec 08             	sub    $0x8,%esp
 263:	68 a7 0a 00 00       	push   $0xaa7
 268:	6a 01                	push   $0x1
 26a:	e8 f1 03 00 00       	call   660 <printf>
 26f:	83 c4 10             	add    $0x10,%esp
 272:	e9 06 fe ff ff       	jmp    7d <test_nice+0x3d>
 277:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
 27e:	66 90                	xchg   %ax,%ax
                printf(1, "OK\n");
 280:	83 ec 08             	sub    $0x8,%esp
 283:	68 a7 0a 00 00       	push   $0xaa7
 288:	6a 01                	push   $0x1
 28a:	e8 d1 03 00 00       	call   660 <printf>
                exit();
 28f:	e8 5f 02 00 00       	call   4f3 <exit>
 294:	66 90                	xchg   %ax,%ax
 296:	66 90                	xchg   %ax,%ax
 298:	66 90                	xchg   %ax,%ax
 29a:	66 90                	xchg   %ax,%ax
 29c:	66 90                	xchg   %ax,%ax
 29e:	66 90                	xchg   %ax,%ax

000002a0 <strcpy>:
#include "user.h"
#include "x86.h"

char*
strcpy(char *s, const char *t)
{
 2a0:	55                   	push   %ebp
  char *os;

  os = s;
  while((*s++ = *t++) != 0)
 2a1:	31 c0                	xor    %eax,%eax
{
 2a3:	89 e5                	mov    %esp,%ebp
 2a5:	53                   	push   %ebx
 2a6:	8b 4d 08             	mov    0x8(%ebp),%ecx
 2a9:	8b 5d 0c             	mov    0xc(%ebp),%ebx
 2ac:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi
  while((*s++ = *t++) != 0)
 2b0:	0f b6 14 03          	movzbl (%ebx,%eax,1),%edx
 2b4:	88 14 01             	mov    %dl,(%ecx,%eax,1)
 2b7:	83 c0 01             	add    $0x1,%eax
 2ba:	84 d2                	test   %dl,%dl
 2bc:	75 f2                	jne    2b0 <strcpy+0x10>
    ;
  return os;
}
 2be:	8b 5d fc             	mov    -0x4(%ebp),%ebx
 2c1:	89 c8                	mov    %ecx,%eax
 2c3:	c9                   	leave  
 2c4:	c3                   	ret    
 2c5:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
 2cc:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi

000002d0 <strcmp>:

int
strcmp(const char *p, const char *q)
{
 2d0:	55                   	push   %ebp
 2d1:	89 e5                	mov    %esp,%ebp
 2d3:	53                   	push   %ebx
 2d4:	8b 55 08             	mov    0x8(%ebp),%edx
 2d7:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  while(*p && *p == *q)
 2da:	0f b6 02             	movzbl (%edx),%eax
 2dd:	84 c0                	test   %al,%al
 2df:	75 17                	jne    2f8 <strcmp+0x28>
 2e1:	eb 3a                	jmp    31d <strcmp+0x4d>
 2e3:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi
 2e7:	90                   	nop
 2e8:	0f b6 42 01          	movzbl 0x1(%edx),%eax
    p++, q++;
 2ec:	83 c2 01             	add    $0x1,%edx
 2ef:	8d 59 01             	lea    0x1(%ecx),%ebx
  while(*p && *p == *q)
 2f2:	84 c0                	test   %al,%al
 2f4:	74 1a                	je     310 <strcmp+0x40>
    p++, q++;
 2f6:	89 d9                	mov    %ebx,%ecx
  while(*p && *p == *q)
 2f8:	0f b6 19             	movzbl (%ecx),%ebx
 2fb:	38 c3                	cmp    %al,%bl
 2fd:	74 e9                	je     2e8 <strcmp+0x18>
  return (uchar)*p - (uchar)*q;
 2ff:	29 d8                	sub    %ebx,%eax
}
 301:	8b 5d fc             	mov    -0x4(%ebp),%ebx
 304:	c9                   	leave  
 305:	c3                   	ret    
 306:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
 30d:	8d 76 00             	lea    0x0(%esi),%esi
  return (uchar)*p - (uchar)*q;
 310:	0f b6 59 01          	movzbl 0x1(%ecx),%ebx
 314:	31 c0                	xor    %eax,%eax
 316:	29 d8                	sub    %ebx,%eax
}
 318:	8b 5d fc             	mov    -0x4(%ebp),%ebx
 31b:	c9                   	leave  
 31c:	c3                   	ret    
  return (uchar)*p - (uchar)*q;
 31d:	0f b6 19             	movzbl (%ecx),%ebx
 320:	31 c0                	xor    %eax,%eax
 322:	eb db                	jmp    2ff <strcmp+0x2f>
 324:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
 32b:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi
 32f:	90                   	nop

00000330 <strlen>:

uint
strlen(const char *s)
{
 330:	55                   	push   %ebp
 331:	89 e5                	mov    %esp,%ebp
 333:	8b 55 08             	mov    0x8(%ebp),%edx
  int n;

  for(n = 0; s[n]; n++)
 336:	80 3a 00             	cmpb   $0x0,(%edx)
 339:	74 15                	je     350 <strlen+0x20>
 33b:	31 c0                	xor    %eax,%eax
 33d:	8d 76 00             	lea    0x0(%esi),%esi
 340:	83 c0 01             	add    $0x1,%eax
 343:	80 3c 02 00          	cmpb   $0x0,(%edx,%eax,1)
 347:	89 c1                	mov    %eax,%ecx
 349:	75 f5                	jne    340 <strlen+0x10>
    ;
  return n;
}
 34b:	89 c8                	mov    %ecx,%eax
 34d:	5d                   	pop    %ebp
 34e:	c3                   	ret    
 34f:	90                   	nop
  for(n = 0; s[n]; n++)
 350:	31 c9                	xor    %ecx,%ecx
}
 352:	5d                   	pop    %ebp
 353:	89 c8                	mov    %ecx,%eax
 355:	c3                   	ret    
 356:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
 35d:	8d 76 00             	lea    0x0(%esi),%esi

00000360 <memset>:

void*
memset(void *dst, int c, uint n)
{
 360:	55                   	push   %ebp
 361:	89 e5                	mov    %esp,%ebp
 363:	57                   	push   %edi
 364:	8b 55 08             	mov    0x8(%ebp),%edx
}

static inline void
stosb(void *addr, int data, int cnt)
{
  asm volatile("cld; rep stosb" :
 367:	8b 4d 10             	mov    0x10(%ebp),%ecx
 36a:	8b 45 0c             	mov    0xc(%ebp),%eax
 36d:	89 d7                	mov    %edx,%edi
 36f:	fc                   	cld    
 370:	f3 aa                	rep stos %al,%es:(%edi)
  stosb(dst, c, n);
  return dst;
}
 372:	8b 7d fc             	mov    -0x4(%ebp),%edi
 375:	89 d0                	mov    %edx,%eax
 377:	c9                   	leave  
 378:	c3                   	ret    
 379:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi

00000380 <strchr>:

char*
strchr(const char *s, char c)
{
 380:	55                   	push   %ebp
 381:	89 e5                	mov    %esp,%ebp
 383:	8b 45 08             	mov    0x8(%ebp),%eax
 386:	0f b6 4d 0c          	movzbl 0xc(%ebp),%ecx
  for(; *s; s++)
 38a:	0f b6 10             	movzbl (%eax),%edx
 38d:	84 d2                	test   %dl,%dl
 38f:	75 12                	jne    3a3 <strchr+0x23>
 391:	eb 1d                	jmp    3b0 <strchr+0x30>
 393:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi
 397:	90                   	nop
 398:	0f b6 50 01          	movzbl 0x1(%eax),%edx
 39c:	83 c0 01             	add    $0x1,%eax
 39f:	84 d2                	test   %dl,%dl
 3a1:	74 0d                	je     3b0 <strchr+0x30>
    if(*s == c)
 3a3:	38 d1                	cmp    %dl,%cl
 3a5:	75 f1                	jne    398 <strchr+0x18>
      return (char*)s;
  return 0;
}
 3a7:	5d                   	pop    %ebp
 3a8:	c3                   	ret    
 3a9:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
  return 0;
 3b0:	31 c0                	xor    %eax,%eax
}
 3b2:	5d                   	pop    %ebp
 3b3:	c3                   	ret    
 3b4:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
 3bb:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi
 3bf:	90                   	nop

000003c0 <gets>:

char*
gets(char *buf, int max)
{
 3c0:	55                   	push   %ebp
 3c1:	89 e5                	mov    %esp,%ebp
 3c3:	57                   	push   %edi
 3c4:	56                   	push   %esi
  int i, cc;
  char c;

  for(i=0; i+1 < max; ){
    cc = read(0, &c, 1);
 3c5:	8d 7d e7             	lea    -0x19(%ebp),%edi
{
 3c8:	53                   	push   %ebx
  for(i=0; i+1 < max; ){
 3c9:	31 db                	xor    %ebx,%ebx
{
 3cb:	83 ec 1c             	sub    $0x1c,%esp
  for(i=0; i+1 < max; ){
 3ce:	eb 27                	jmp    3f7 <gets+0x37>
    cc = read(0, &c, 1);
 3d0:	83 ec 04             	sub    $0x4,%esp
 3d3:	6a 01                	push   $0x1
 3d5:	57                   	push   %edi
 3d6:	6a 00                	push   $0x0
 3d8:	e8 2e 01 00 00       	call   50b <read>
    if(cc < 1)
 3dd:	83 c4 10             	add    $0x10,%esp
 3e0:	85 c0                	test   %eax,%eax
 3e2:	7e 1d                	jle    401 <gets+0x41>
      break;
    buf[i++] = c;
 3e4:	0f b6 45 e7          	movzbl -0x19(%ebp),%eax
 3e8:	8b 55 08             	mov    0x8(%ebp),%edx
 3eb:	88 44 1a ff          	mov    %al,-0x1(%edx,%ebx,1)
    if(c == '\n' || c == '\r')
 3ef:	3c 0a                	cmp    $0xa,%al
 3f1:	74 1d                	je     410 <gets+0x50>
 3f3:	3c 0d                	cmp    $0xd,%al
 3f5:	74 19                	je     410 <gets+0x50>
  for(i=0; i+1 < max; ){
 3f7:	89 de                	mov    %ebx,%esi
 3f9:	83 c3 01             	add    $0x1,%ebx
 3fc:	3b 5d 0c             	cmp    0xc(%ebp),%ebx
 3ff:	7c cf                	jl     3d0 <gets+0x10>
      break;
  }
  buf[i] = '\0';
 401:	8b 45 08             	mov    0x8(%ebp),%eax
 404:	c6 04 30 00          	movb   $0x0,(%eax,%esi,1)
  return buf;
}
 408:	8d 65 f4             	lea    -0xc(%ebp),%esp
 40b:	5b                   	pop    %ebx
 40c:	5e                   	pop    %esi
 40d:	5f                   	pop    %edi
 40e:	5d                   	pop    %ebp
 40f:	c3                   	ret    
  buf[i] = '\0';
 410:	8b 45 08             	mov    0x8(%ebp),%eax
 413:	89 de                	mov    %ebx,%esi
 415:	c6 04 30 00          	movb   $0x0,(%eax,%esi,1)
}
 419:	8d 65 f4             	lea    -0xc(%ebp),%esp
 41c:	5b                   	pop    %ebx
 41d:	5e                   	pop    %esi
 41e:	5f                   	pop    %edi
 41f:	5d                   	pop    %ebp
 420:	c3                   	ret    
 421:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
 428:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
 42f:	90                   	nop

00000430 <stat>:

int
stat(const char *n, struct stat *st)
{
 430:	55                   	push   %ebp
 431:	89 e5                	mov    %esp,%ebp
 433:	56                   	push   %esi
 434:	53                   	push   %ebx
  int fd;
  int r;

  fd = open(n, O_RDONLY);
 435:	83 ec 08             	sub    $0x8,%esp
 438:	6a 00                	push   $0x0
 43a:	ff 75 08             	push   0x8(%ebp)
 43d:	e8 f1 00 00 00       	call   533 <open>
  if(fd < 0)
 442:	83 c4 10             	add    $0x10,%esp
 445:	85 c0                	test   %eax,%eax
 447:	78 27                	js     470 <stat+0x40>
    return -1;
  r = fstat(fd, st);
 449:	83 ec 08             	sub    $0x8,%esp
 44c:	ff 75 0c             	push   0xc(%ebp)
 44f:	89 c3                	mov    %eax,%ebx
 451:	50                   	push   %eax
 452:	e8 f4 00 00 00       	call   54b <fstat>
  close(fd);
 457:	89 1c 24             	mov    %ebx,(%esp)
  r = fstat(fd, st);
 45a:	89 c6                	mov    %eax,%esi
  close(fd);
 45c:	e8 ba 00 00 00       	call   51b <close>
  return r;
 461:	83 c4 10             	add    $0x10,%esp
}
 464:	8d 65 f8             	lea    -0x8(%ebp),%esp
 467:	89 f0                	mov    %esi,%eax
 469:	5b                   	pop    %ebx
 46a:	5e                   	pop    %esi
 46b:	5d                   	pop    %ebp
 46c:	c3                   	ret    
 46d:	8d 76 00             	lea    0x0(%esi),%esi
    return -1;
 470:	be ff ff ff ff       	mov    $0xffffffff,%esi
 475:	eb ed                	jmp    464 <stat+0x34>
 477:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
 47e:	66 90                	xchg   %ax,%ax

00000480 <atoi>:

int
atoi(const char *s)
{
 480:	55                   	push   %ebp
 481:	89 e5                	mov    %esp,%ebp
 483:	53                   	push   %ebx
 484:	8b 55 08             	mov    0x8(%ebp),%edx
  int n;

  n = 0;
  while('0' <= *s && *s <= '9')
 487:	0f be 02             	movsbl (%edx),%eax
 48a:	8d 48 d0             	lea    -0x30(%eax),%ecx
 48d:	80 f9 09             	cmp    $0x9,%cl
  n = 0;
 490:	b9 00 00 00 00       	mov    $0x0,%ecx
  while('0' <= *s && *s <= '9')
 495:	77 1e                	ja     4b5 <atoi+0x35>
 497:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
 49e:	66 90                	xchg   %ax,%ax
    n = n*10 + *s++ - '0';
 4a0:	83 c2 01             	add    $0x1,%edx
 4a3:	8d 0c 89             	lea    (%ecx,%ecx,4),%ecx
 4a6:	8d 4c 48 d0          	lea    -0x30(%eax,%ecx,2),%ecx
  while('0' <= *s && *s <= '9')
 4aa:	0f be 02             	movsbl (%edx),%eax
 4ad:	8d 58 d0             	lea    -0x30(%eax),%ebx
 4b0:	80 fb 09             	cmp    $0x9,%bl
 4b3:	76 eb                	jbe    4a0 <atoi+0x20>
  return n;
}
 4b5:	8b 5d fc             	mov    -0x4(%ebp),%ebx
 4b8:	89 c8                	mov    %ecx,%eax
 4ba:	c9                   	leave  
 4bb:	c3                   	ret    
 4bc:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi

000004c0 <memmove>:

void*
memmove(void *vdst, const void *vsrc, int n)
{
 4c0:	55                   	push   %ebp
 4c1:	89 e5                	mov    %esp,%ebp
 4c3:	57                   	push   %edi
 4c4:	8b 45 10             	mov    0x10(%ebp),%eax
 4c7:	8b 55 08             	mov    0x8(%ebp),%edx
 4ca:	56                   	push   %esi
 4cb:	8b 75 0c             	mov    0xc(%ebp),%esi
  char *dst;
  const char *src;

  dst = vdst;
  src = vsrc;
  while(n-- > 0)
 4ce:	85 c0                	test   %eax,%eax
 4d0:	7e 13                	jle    4e5 <memmove+0x25>
 4d2:	01 d0                	add    %edx,%eax
  dst = vdst;
 4d4:	89 d7                	mov    %edx,%edi
 4d6:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
 4dd:	8d 76 00             	lea    0x0(%esi),%esi
    *dst++ = *src++;
 4e0:	a4                   	movsb  %ds:(%esi),%es:(%edi)
  while(n-- > 0)
 4e1:	39 f8                	cmp    %edi,%eax
 4e3:	75 fb                	jne    4e0 <memmove+0x20>
  return vdst;
}
 4e5:	5e                   	pop    %esi
 4e6:	89 d0                	mov    %edx,%eax
 4e8:	5f                   	pop    %edi
 4e9:	5d                   	pop    %ebp
 4ea:	c3                   	ret    

000004eb <fork>:
  name: \
    movl $SYS_ ## name, %eax; \
    int $T_SYSCALL; \
    ret

SYSCALL(fork)
 4eb:	b8 01 00 00 00       	mov    $0x1,%eax
 4f0:	cd 40                	int    $0x40
 4f2:	c3                   	ret    

000004f3 <exit>:
SYSCALL(exit)
 4f3:	b8 02 00 00 00       	mov    $0x2,%eax
 4f8:	cd 40                	int    $0x40
 4fa:	c3                   	ret    

000004fb <wait>:
SYSCALL(wait)
 4fb:	b8 03 00 00 00       	mov    $0x3,%eax
 500:	cd 40                	int    $0x40
 502:	c3                   	ret    

00000503 <pipe>:
SYSCALL(pipe)
 503:	b8 04 00 00 00       	mov    $0x4,%eax
 508:	cd 40                	int    $0x40
 50a:	c3                   	ret    

0000050b <read>:
SYSCALL(read)
 50b:	b8 05 00 00 00       	mov    $0x5,%eax
 510:	cd 40                	int    $0x40
 512:	c3                   	ret    

00000513 <write>:
SYSCALL(write)
 513:	b8 10 00 00 00       	mov    $0x10,%eax
 518:	cd 40                	int    $0x40
 51a:	c3                   	ret    

0000051b <close>:
SYSCALL(close)
 51b:	b8 15 00 00 00       	mov    $0x15,%eax
 520:	cd 40                	int    $0x40
 522:	c3                   	ret    

00000523 <kill>:
SYSCALL(kill)
 523:	b8 06 00 00 00       	mov    $0x6,%eax
 528:	cd 40                	int    $0x40
 52a:	c3                   	ret    

0000052b <exec>:
SYSCALL(exec)
 52b:	b8 07 00 00 00       	mov    $0x7,%eax
 530:	cd 40                	int    $0x40
 532:	c3                   	ret    

00000533 <open>:
SYSCALL(open)
 533:	b8 0f 00 00 00       	mov    $0xf,%eax
 538:	cd 40                	int    $0x40
 53a:	c3                   	ret    

0000053b <mknod>:
SYSCALL(mknod)
 53b:	b8 11 00 00 00       	mov    $0x11,%eax
 540:	cd 40                	int    $0x40
 542:	c3                   	ret    

00000543 <unlink>:
SYSCALL(unlink)
 543:	b8 12 00 00 00       	mov    $0x12,%eax
 548:	cd 40                	int    $0x40
 54a:	c3                   	ret    

0000054b <fstat>:
SYSCALL(fstat)
 54b:	b8 08 00 00 00       	mov    $0x8,%eax
 550:	cd 40                	int    $0x40
 552:	c3                   	ret    

00000553 <link>:
SYSCALL(link)
 553:	b8 13 00 00 00       	mov    $0x13,%eax
 558:	cd 40                	int    $0x40
 55a:	c3                   	ret    

0000055b <mkdir>:
SYSCALL(mkdir)
 55b:	b8 14 00 00 00       	mov    $0x14,%eax
 560:	cd 40                	int    $0x40
 562:	c3                   	ret    

00000563 <chdir>:
SYSCALL(chdir)
 563:	b8 09 00 00 00       	mov    $0x9,%eax
 568:	cd 40                	int    $0x40
 56a:	c3                   	ret    

0000056b <dup>:
SYSCALL(dup)
 56b:	b8 0a 00 00 00       	mov    $0xa,%eax
 570:	cd 40                	int    $0x40
 572:	c3                   	ret    

00000573 <getpid>:
SYSCALL(getpid)
 573:	b8 0b 00 00 00       	mov    $0xb,%eax
 578:	cd 40                	int    $0x40
 57a:	c3                   	ret    

0000057b <sbrk>:
SYSCALL(sbrk)
 57b:	b8 0c 00 00 00       	mov    $0xc,%eax
 580:	cd 40                	int    $0x40
 582:	c3                   	ret    

00000583 <sleep>:
SYSCALL(sleep)
 583:	b8 0d 00 00 00       	mov    $0xd,%eax
 588:	cd 40                	int    $0x40
 58a:	c3                   	ret    

0000058b <uptime>:
SYSCALL(uptime)
 58b:	b8 0e 00 00 00       	mov    $0xe,%eax
 590:	cd 40                	int    $0x40
 592:	c3                   	ret    

00000593 <getnice>:
SYSCALL(getnice)
 593:	b8 16 00 00 00       	mov    $0x16,%eax
 598:	cd 40                	int    $0x40
 59a:	c3                   	ret    

0000059b <setnice>:
SYSCALL(setnice)
 59b:	b8 17 00 00 00       	mov    $0x17,%eax
 5a0:	cd 40                	int    $0x40
 5a2:	c3                   	ret    

000005a3 <ps>:
SYSCALL(ps)
 5a3:	b8 18 00 00 00       	mov    $0x18,%eax
 5a8:	cd 40                	int    $0x40
 5aa:	c3                   	ret    
 5ab:	66 90                	xchg   %ax,%ax
 5ad:	66 90                	xchg   %ax,%ax
 5af:	90                   	nop

000005b0 <printint>:
  write(fd, &c, 1);
}

static void
printint(int fd, int xx, int base, int sgn)
{
 5b0:	55                   	push   %ebp
 5b1:	89 e5                	mov    %esp,%ebp
 5b3:	57                   	push   %edi
 5b4:	56                   	push   %esi
 5b5:	53                   	push   %ebx
 5b6:	83 ec 3c             	sub    $0x3c,%esp
 5b9:	89 4d c4             	mov    %ecx,-0x3c(%ebp)
  uint x;

  neg = 0;
  if(sgn && xx < 0){
    neg = 1;
    x = -xx;
 5bc:	89 d1                	mov    %edx,%ecx
{
 5be:	89 45 b8             	mov    %eax,-0x48(%ebp)
  if(sgn && xx < 0){
 5c1:	85 d2                	test   %edx,%edx
 5c3:	0f 89 7f 00 00 00    	jns    648 <printint+0x98>
 5c9:	f6 45 08 01          	testb  $0x1,0x8(%ebp)
 5cd:	74 79                	je     648 <printint+0x98>
    neg = 1;
 5cf:	c7 45 bc 01 00 00 00 	movl   $0x1,-0x44(%ebp)
    x = -xx;
 5d6:	f7 d9                	neg    %ecx
  } else {
    x = xx;
  }

  i = 0;
 5d8:	31 db                	xor    %ebx,%ebx
 5da:	8d 75 d7             	lea    -0x29(%ebp),%esi
 5dd:	8d 76 00             	lea    0x0(%esi),%esi
  do{
    buf[i++] = digits[x % base];
 5e0:	89 c8                	mov    %ecx,%eax
 5e2:	31 d2                	xor    %edx,%edx
 5e4:	89 cf                	mov    %ecx,%edi
 5e6:	f7 75 c4             	divl   -0x3c(%ebp)
 5e9:	0f b6 92 3c 0b 00 00 	movzbl 0xb3c(%edx),%edx
 5f0:	89 45 c0             	mov    %eax,-0x40(%ebp)
 5f3:	89 d8                	mov    %ebx,%eax
 5f5:	8d 5b 01             	lea    0x1(%ebx),%ebx
  }while((x /= base) != 0);
 5f8:	8b 4d c0             	mov    -0x40(%ebp),%ecx
    buf[i++] = digits[x % base];
 5fb:	88 14 1e             	mov    %dl,(%esi,%ebx,1)
  }while((x /= base) != 0);
 5fe:	39 7d c4             	cmp    %edi,-0x3c(%ebp)
 601:	76 dd                	jbe    5e0 <printint+0x30>
  if(neg)
 603:	8b 4d bc             	mov    -0x44(%ebp),%ecx
 606:	85 c9                	test   %ecx,%ecx
 608:	74 0c                	je     616 <printint+0x66>
    buf[i++] = '-';
 60a:	c6 44 1d d8 2d       	movb   $0x2d,-0x28(%ebp,%ebx,1)
    buf[i++] = digits[x % base];
 60f:	89 d8                	mov    %ebx,%eax
    buf[i++] = '-';
 611:	ba 2d 00 00 00       	mov    $0x2d,%edx

  while(--i >= 0)
 616:	8b 7d b8             	mov    -0x48(%ebp),%edi
 619:	8d 5c 05 d7          	lea    -0x29(%ebp,%eax,1),%ebx
 61d:	eb 07                	jmp    626 <printint+0x76>
 61f:	90                   	nop
    putc(fd, buf[i]);
 620:	0f b6 13             	movzbl (%ebx),%edx
 623:	83 eb 01             	sub    $0x1,%ebx
  write(fd, &c, 1);
 626:	83 ec 04             	sub    $0x4,%esp
 629:	88 55 d7             	mov    %dl,-0x29(%ebp)
 62c:	6a 01                	push   $0x1
 62e:	56                   	push   %esi
 62f:	57                   	push   %edi
 630:	e8 de fe ff ff       	call   513 <write>
  while(--i >= 0)
 635:	83 c4 10             	add    $0x10,%esp
 638:	39 de                	cmp    %ebx,%esi
 63a:	75 e4                	jne    620 <printint+0x70>
}
 63c:	8d 65 f4             	lea    -0xc(%ebp),%esp
 63f:	5b                   	pop    %ebx
 640:	5e                   	pop    %esi
 641:	5f                   	pop    %edi
 642:	5d                   	pop    %ebp
 643:	c3                   	ret    
 644:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi
  neg = 0;
 648:	c7 45 bc 00 00 00 00 	movl   $0x0,-0x44(%ebp)
 64f:	eb 87                	jmp    5d8 <printint+0x28>
 651:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
 658:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
 65f:	90                   	nop

00000660 <printf>:

// Print to the given fd. Only understands %d, %x, %p, %s.
void
printf(int fd, const char *fmt, ...)
{
 660:	55                   	push   %ebp
 661:	89 e5                	mov    %esp,%ebp
 663:	57                   	push   %edi
 664:	56                   	push   %esi
 665:	53                   	push   %ebx
 666:	83 ec 2c             	sub    $0x2c,%esp
  int c, i, state;
  uint *ap;

  state = 0;
  ap = (uint*)(void*)&fmt + 1;
  for(i = 0; fmt[i]; i++){
 669:	8b 5d 0c             	mov    0xc(%ebp),%ebx
{
 66c:	8b 75 08             	mov    0x8(%ebp),%esi
  for(i = 0; fmt[i]; i++){
 66f:	0f b6 13             	movzbl (%ebx),%edx
 672:	84 d2                	test   %dl,%dl
 674:	74 6a                	je     6e0 <printf+0x80>
  ap = (uint*)(void*)&fmt + 1;
 676:	8d 45 10             	lea    0x10(%ebp),%eax
 679:	83 c3 01             	add    $0x1,%ebx
  write(fd, &c, 1);
 67c:	8d 7d e7             	lea    -0x19(%ebp),%edi
  state = 0;
 67f:	31 c9                	xor    %ecx,%ecx
  ap = (uint*)(void*)&fmt + 1;
 681:	89 45 d0             	mov    %eax,-0x30(%ebp)
 684:	eb 36                	jmp    6bc <printf+0x5c>
 686:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
 68d:	8d 76 00             	lea    0x0(%esi),%esi
 690:	89 4d d4             	mov    %ecx,-0x2c(%ebp)
    c = fmt[i] & 0xff;
    if(state == 0){
      if(c == '%'){
        state = '%';
 693:	b9 25 00 00 00       	mov    $0x25,%ecx
      if(c == '%'){
 698:	83 f8 25             	cmp    $0x25,%eax
 69b:	74 15                	je     6b2 <printf+0x52>
  write(fd, &c, 1);
 69d:	83 ec 04             	sub    $0x4,%esp
 6a0:	88 55 e7             	mov    %dl,-0x19(%ebp)
 6a3:	6a 01                	push   $0x1
 6a5:	57                   	push   %edi
 6a6:	56                   	push   %esi
 6a7:	e8 67 fe ff ff       	call   513 <write>
 6ac:	8b 4d d4             	mov    -0x2c(%ebp),%ecx
      } else {
        putc(fd, c);
 6af:	83 c4 10             	add    $0x10,%esp
  for(i = 0; fmt[i]; i++){
 6b2:	0f b6 13             	movzbl (%ebx),%edx
 6b5:	83 c3 01             	add    $0x1,%ebx
 6b8:	84 d2                	test   %dl,%dl
 6ba:	74 24                	je     6e0 <printf+0x80>
    c = fmt[i] & 0xff;
 6bc:	0f b6 c2             	movzbl %dl,%eax
    if(state == 0){
 6bf:	85 c9                	test   %ecx,%ecx
 6c1:	74 cd                	je     690 <printf+0x30>
      }
    } else if(state == '%'){
 6c3:	83 f9 25             	cmp    $0x25,%ecx
 6c6:	75 ea                	jne    6b2 <printf+0x52>
      if(c == 'd'){
 6c8:	83 f8 25             	cmp    $0x25,%eax
 6cb:	0f 84 07 01 00 00    	je     7d8 <printf+0x178>
 6d1:	83 e8 63             	sub    $0x63,%eax
 6d4:	83 f8 15             	cmp    $0x15,%eax
 6d7:	77 17                	ja     6f0 <printf+0x90>
 6d9:	ff 24 85 e4 0a 00 00 	jmp    *0xae4(,%eax,4)
        putc(fd, c);
      }
      state = 0;
    }
  }
}
 6e0:	8d 65 f4             	lea    -0xc(%ebp),%esp
 6e3:	5b                   	pop    %ebx
 6e4:	5e                   	pop    %esi
 6e5:	5f                   	pop    %edi
 6e6:	5d                   	pop    %ebp
 6e7:	c3                   	ret    
 6e8:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
 6ef:	90                   	nop
  write(fd, &c, 1);
 6f0:	83 ec 04             	sub    $0x4,%esp
 6f3:	88 55 d4             	mov    %dl,-0x2c(%ebp)
 6f6:	6a 01                	push   $0x1
 6f8:	57                   	push   %edi
 6f9:	56                   	push   %esi
 6fa:	c6 45 e7 25          	movb   $0x25,-0x19(%ebp)
 6fe:	e8 10 fe ff ff       	call   513 <write>
        putc(fd, c);
 703:	0f b6 55 d4          	movzbl -0x2c(%ebp),%edx
  write(fd, &c, 1);
 707:	83 c4 0c             	add    $0xc,%esp
 70a:	88 55 e7             	mov    %dl,-0x19(%ebp)
 70d:	6a 01                	push   $0x1
 70f:	57                   	push   %edi
 710:	56                   	push   %esi
 711:	e8 fd fd ff ff       	call   513 <write>
        putc(fd, c);
 716:	83 c4 10             	add    $0x10,%esp
      state = 0;
 719:	31 c9                	xor    %ecx,%ecx
 71b:	eb 95                	jmp    6b2 <printf+0x52>
 71d:	8d 76 00             	lea    0x0(%esi),%esi
        printint(fd, *ap, 16, 0);
 720:	83 ec 0c             	sub    $0xc,%esp
 723:	b9 10 00 00 00       	mov    $0x10,%ecx
 728:	6a 00                	push   $0x0
 72a:	8b 45 d0             	mov    -0x30(%ebp),%eax
 72d:	8b 10                	mov    (%eax),%edx
 72f:	89 f0                	mov    %esi,%eax
 731:	e8 7a fe ff ff       	call   5b0 <printint>
        ap++;
 736:	83 45 d0 04          	addl   $0x4,-0x30(%ebp)
 73a:	83 c4 10             	add    $0x10,%esp
      state = 0;
 73d:	31 c9                	xor    %ecx,%ecx
 73f:	e9 6e ff ff ff       	jmp    6b2 <printf+0x52>
 744:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi
        s = (char*)*ap;
 748:	8b 45 d0             	mov    -0x30(%ebp),%eax
 74b:	8b 10                	mov    (%eax),%edx
        ap++;
 74d:	83 c0 04             	add    $0x4,%eax
 750:	89 45 d0             	mov    %eax,-0x30(%ebp)
        if(s == 0)
 753:	85 d2                	test   %edx,%edx
 755:	0f 84 8d 00 00 00    	je     7e8 <printf+0x188>
        while(*s != 0){
 75b:	0f b6 02             	movzbl (%edx),%eax
      state = 0;
 75e:	31 c9                	xor    %ecx,%ecx
        while(*s != 0){
 760:	84 c0                	test   %al,%al
 762:	0f 84 4a ff ff ff    	je     6b2 <printf+0x52>
 768:	89 5d d4             	mov    %ebx,-0x2c(%ebp)
 76b:	89 d3                	mov    %edx,%ebx
 76d:	8d 76 00             	lea    0x0(%esi),%esi
  write(fd, &c, 1);
 770:	83 ec 04             	sub    $0x4,%esp
          s++;
 773:	83 c3 01             	add    $0x1,%ebx
 776:	88 45 e7             	mov    %al,-0x19(%ebp)
  write(fd, &c, 1);
 779:	6a 01                	push   $0x1
 77b:	57                   	push   %edi
 77c:	56                   	push   %esi
 77d:	e8 91 fd ff ff       	call   513 <write>
        while(*s != 0){
 782:	0f b6 03             	movzbl (%ebx),%eax
 785:	83 c4 10             	add    $0x10,%esp
 788:	84 c0                	test   %al,%al
 78a:	75 e4                	jne    770 <printf+0x110>
      state = 0;
 78c:	8b 5d d4             	mov    -0x2c(%ebp),%ebx
 78f:	31 c9                	xor    %ecx,%ecx
 791:	e9 1c ff ff ff       	jmp    6b2 <printf+0x52>
 796:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
 79d:	8d 76 00             	lea    0x0(%esi),%esi
        printint(fd, *ap, 10, 1);
 7a0:	83 ec 0c             	sub    $0xc,%esp
 7a3:	b9 0a 00 00 00       	mov    $0xa,%ecx
 7a8:	6a 01                	push   $0x1
 7aa:	e9 7b ff ff ff       	jmp    72a <printf+0xca>
 7af:	90                   	nop
        putc(fd, *ap);
 7b0:	8b 45 d0             	mov    -0x30(%ebp),%eax
  write(fd, &c, 1);
 7b3:	83 ec 04             	sub    $0x4,%esp
        putc(fd, *ap);
 7b6:	8b 00                	mov    (%eax),%eax
  write(fd, &c, 1);
 7b8:	6a 01                	push   $0x1
 7ba:	57                   	push   %edi
 7bb:	56                   	push   %esi
        putc(fd, *ap);
 7bc:	88 45 e7             	mov    %al,-0x19(%ebp)
  write(fd, &c, 1);
 7bf:	e8 4f fd ff ff       	call   513 <write>
        ap++;
 7c4:	83 45 d0 04          	addl   $0x4,-0x30(%ebp)
 7c8:	83 c4 10             	add    $0x10,%esp
      state = 0;
 7cb:	31 c9                	xor    %ecx,%ecx
 7cd:	e9 e0 fe ff ff       	jmp    6b2 <printf+0x52>
 7d2:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
        putc(fd, c);
 7d8:	88 55 e7             	mov    %dl,-0x19(%ebp)
  write(fd, &c, 1);
 7db:	83 ec 04             	sub    $0x4,%esp
 7de:	e9 2a ff ff ff       	jmp    70d <printf+0xad>
 7e3:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi
 7e7:	90                   	nop
          s = "(null)";
 7e8:	ba da 0a 00 00       	mov    $0xada,%edx
        while(*s != 0){
 7ed:	89 5d d4             	mov    %ebx,-0x2c(%ebp)
 7f0:	b8 28 00 00 00       	mov    $0x28,%eax
 7f5:	89 d3                	mov    %edx,%ebx
 7f7:	e9 74 ff ff ff       	jmp    770 <printf+0x110>
 7fc:	66 90                	xchg   %ax,%ax
 7fe:	66 90                	xchg   %ax,%ax

00000800 <free>:
static Header base;
static Header *freep;

void
free(void *ap)
{
 800:	55                   	push   %ebp
  Header *bp, *p;

  bp = (Header*)ap - 1;
  for(p = freep; !(bp > p && bp < p->s.ptr); p = p->s.ptr)
 801:	a1 0c 0e 00 00       	mov    0xe0c,%eax
{
 806:	89 e5                	mov    %esp,%ebp
 808:	57                   	push   %edi
 809:	56                   	push   %esi
 80a:	53                   	push   %ebx
 80b:	8b 5d 08             	mov    0x8(%ebp),%ebx
  bp = (Header*)ap - 1;
 80e:	8d 4b f8             	lea    -0x8(%ebx),%ecx
  for(p = freep; !(bp > p && bp < p->s.ptr); p = p->s.ptr)
 811:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
 818:	89 c2                	mov    %eax,%edx
 81a:	8b 00                	mov    (%eax),%eax
 81c:	39 ca                	cmp    %ecx,%edx
 81e:	73 30                	jae    850 <free+0x50>
 820:	39 c1                	cmp    %eax,%ecx
 822:	72 04                	jb     828 <free+0x28>
    if(p >= p->s.ptr && (bp > p || bp < p->s.ptr))
 824:	39 c2                	cmp    %eax,%edx
 826:	72 f0                	jb     818 <free+0x18>
      break;
  if(bp + bp->s.size == p->s.ptr){
 828:	8b 73 fc             	mov    -0x4(%ebx),%esi
 82b:	8d 3c f1             	lea    (%ecx,%esi,8),%edi
 82e:	39 f8                	cmp    %edi,%eax
 830:	74 30                	je     862 <free+0x62>
    bp->s.size += p->s.ptr->s.size;
    bp->s.ptr = p->s.ptr->s.ptr;
 832:	89 43 f8             	mov    %eax,-0x8(%ebx)
  } else
    bp->s.ptr = p->s.ptr;
  if(p + p->s.size == bp){
 835:	8b 42 04             	mov    0x4(%edx),%eax
 838:	8d 34 c2             	lea    (%edx,%eax,8),%esi
 83b:	39 f1                	cmp    %esi,%ecx
 83d:	74 3a                	je     879 <free+0x79>
    p->s.size += bp->s.size;
    p->s.ptr = bp->s.ptr;
 83f:	89 0a                	mov    %ecx,(%edx)
  } else
    p->s.ptr = bp;
  freep = p;
}
 841:	5b                   	pop    %ebx
  freep = p;
 842:	89 15 0c 0e 00 00    	mov    %edx,0xe0c
}
 848:	5e                   	pop    %esi
 849:	5f                   	pop    %edi
 84a:	5d                   	pop    %ebp
 84b:	c3                   	ret    
 84c:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi
    if(p >= p->s.ptr && (bp > p || bp < p->s.ptr))
 850:	39 c2                	cmp    %eax,%edx
 852:	72 c4                	jb     818 <free+0x18>
 854:	39 c1                	cmp    %eax,%ecx
 856:	73 c0                	jae    818 <free+0x18>
  if(bp + bp->s.size == p->s.ptr){
 858:	8b 73 fc             	mov    -0x4(%ebx),%esi
 85b:	8d 3c f1             	lea    (%ecx,%esi,8),%edi
 85e:	39 f8                	cmp    %edi,%eax
 860:	75 d0                	jne    832 <free+0x32>
    bp->s.size += p->s.ptr->s.size;
 862:	03 70 04             	add    0x4(%eax),%esi
 865:	89 73 fc             	mov    %esi,-0x4(%ebx)
    bp->s.ptr = p->s.ptr->s.ptr;
 868:	8b 02                	mov    (%edx),%eax
 86a:	8b 00                	mov    (%eax),%eax
 86c:	89 43 f8             	mov    %eax,-0x8(%ebx)
  if(p + p->s.size == bp){
 86f:	8b 42 04             	mov    0x4(%edx),%eax
 872:	8d 34 c2             	lea    (%edx,%eax,8),%esi
 875:	39 f1                	cmp    %esi,%ecx
 877:	75 c6                	jne    83f <free+0x3f>
    p->s.size += bp->s.size;
 879:	03 43 fc             	add    -0x4(%ebx),%eax
  freep = p;
 87c:	89 15 0c 0e 00 00    	mov    %edx,0xe0c
    p->s.size += bp->s.size;
 882:	89 42 04             	mov    %eax,0x4(%edx)
    p->s.ptr = bp->s.ptr;
 885:	8b 4b f8             	mov    -0x8(%ebx),%ecx
 888:	89 0a                	mov    %ecx,(%edx)
}
 88a:	5b                   	pop    %ebx
 88b:	5e                   	pop    %esi
 88c:	5f                   	pop    %edi
 88d:	5d                   	pop    %ebp
 88e:	c3                   	ret    
 88f:	90                   	nop

00000890 <malloc>:
  return freep;
}

void*
malloc(uint nbytes)
{
 890:	55                   	push   %ebp
 891:	89 e5                	mov    %esp,%ebp
 893:	57                   	push   %edi
 894:	56                   	push   %esi
 895:	53                   	push   %ebx
 896:	83 ec 1c             	sub    $0x1c,%esp
  Header *p, *prevp;
  uint nunits;

  nunits = (nbytes + sizeof(Header) - 1)/sizeof(Header) + 1;
 899:	8b 45 08             	mov    0x8(%ebp),%eax
  if((prevp = freep) == 0){
 89c:	8b 3d 0c 0e 00 00    	mov    0xe0c,%edi
  nunits = (nbytes + sizeof(Header) - 1)/sizeof(Header) + 1;
 8a2:	8d 70 07             	lea    0x7(%eax),%esi
 8a5:	c1 ee 03             	shr    $0x3,%esi
 8a8:	83 c6 01             	add    $0x1,%esi
  if((prevp = freep) == 0){
 8ab:	85 ff                	test   %edi,%edi
 8ad:	0f 84 9d 00 00 00    	je     950 <malloc+0xc0>
    base.s.ptr = freep = prevp = &base;
    base.s.size = 0;
  }
  for(p = prevp->s.ptr; ; prevp = p, p = p->s.ptr){
 8b3:	8b 17                	mov    (%edi),%edx
    if(p->s.size >= nunits){
 8b5:	8b 4a 04             	mov    0x4(%edx),%ecx
 8b8:	39 f1                	cmp    %esi,%ecx
 8ba:	73 6a                	jae    926 <malloc+0x96>
 8bc:	bb 00 10 00 00       	mov    $0x1000,%ebx
 8c1:	39 de                	cmp    %ebx,%esi
 8c3:	0f 43 de             	cmovae %esi,%ebx
  p = sbrk(nu * sizeof(Header));
 8c6:	8d 04 dd 00 00 00 00 	lea    0x0(,%ebx,8),%eax
 8cd:	89 45 e4             	mov    %eax,-0x1c(%ebp)
 8d0:	eb 17                	jmp    8e9 <malloc+0x59>
 8d2:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
  for(p = prevp->s.ptr; ; prevp = p, p = p->s.ptr){
 8d8:	8b 02                	mov    (%edx),%eax
    if(p->s.size >= nunits){
 8da:	8b 48 04             	mov    0x4(%eax),%ecx
 8dd:	39 f1                	cmp    %esi,%ecx
 8df:	73 4f                	jae    930 <malloc+0xa0>
        p->s.size = nunits;
      }
      freep = prevp;
      return (void*)(p + 1);
    }
    if(p == freep)
 8e1:	8b 3d 0c 0e 00 00    	mov    0xe0c,%edi
 8e7:	89 c2                	mov    %eax,%edx
 8e9:	39 d7                	cmp    %edx,%edi
 8eb:	75 eb                	jne    8d8 <malloc+0x48>
  p = sbrk(nu * sizeof(Header));
 8ed:	83 ec 0c             	sub    $0xc,%esp
 8f0:	ff 75 e4             	push   -0x1c(%ebp)
 8f3:	e8 83 fc ff ff       	call   57b <sbrk>
  if(p == (char*)-1)
 8f8:	83 c4 10             	add    $0x10,%esp
 8fb:	83 f8 ff             	cmp    $0xffffffff,%eax
 8fe:	74 1c                	je     91c <malloc+0x8c>
  hp->s.size = nu;
 900:	89 58 04             	mov    %ebx,0x4(%eax)
  free((void*)(hp + 1));
 903:	83 ec 0c             	sub    $0xc,%esp
 906:	83 c0 08             	add    $0x8,%eax
 909:	50                   	push   %eax
 90a:	e8 f1 fe ff ff       	call   800 <free>
  return freep;
 90f:	8b 15 0c 0e 00 00    	mov    0xe0c,%edx
      if((p = morecore(nunits)) == 0)
 915:	83 c4 10             	add    $0x10,%esp
 918:	85 d2                	test   %edx,%edx
 91a:	75 bc                	jne    8d8 <malloc+0x48>
        return 0;
  }
}
 91c:	8d 65 f4             	lea    -0xc(%ebp),%esp
        return 0;
 91f:	31 c0                	xor    %eax,%eax
}
 921:	5b                   	pop    %ebx
 922:	5e                   	pop    %esi
 923:	5f                   	pop    %edi
 924:	5d                   	pop    %ebp
 925:	c3                   	ret    
    if(p->s.size >= nunits){
 926:	89 d0                	mov    %edx,%eax
 928:	89 fa                	mov    %edi,%edx
 92a:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
      if(p->s.size == nunits)
 930:	39 ce                	cmp    %ecx,%esi
 932:	74 4c                	je     980 <malloc+0xf0>
        p->s.size -= nunits;
 934:	29 f1                	sub    %esi,%ecx
 936:	89 48 04             	mov    %ecx,0x4(%eax)
        p += p->s.size;
 939:	8d 04 c8             	lea    (%eax,%ecx,8),%eax
        p->s.size = nunits;
 93c:	89 70 04             	mov    %esi,0x4(%eax)
      freep = prevp;
 93f:	89 15 0c 0e 00 00    	mov    %edx,0xe0c
}
 945:	8d 65 f4             	lea    -0xc(%ebp),%esp
      return (void*)(p + 1);
 948:	83 c0 08             	add    $0x8,%eax
}
 94b:	5b                   	pop    %ebx
 94c:	5e                   	pop    %esi
 94d:	5f                   	pop    %edi
 94e:	5d                   	pop    %ebp
 94f:	c3                   	ret    
    base.s.ptr = freep = prevp = &base;
 950:	c7 05 0c 0e 00 00 10 	movl   $0xe10,0xe0c
 957:	0e 00 00 
    base.s.size = 0;
 95a:	bf 10 0e 00 00       	mov    $0xe10,%edi
    base.s.ptr = freep = prevp = &base;
 95f:	c7 05 10 0e 00 00 10 	movl   $0xe10,0xe10
 966:	0e 00 00 
  for(p = prevp->s.ptr; ; prevp = p, p = p->s.ptr){
 969:	89 fa                	mov    %edi,%edx
    base.s.size = 0;
 96b:	c7 05 14 0e 00 00 00 	movl   $0x0,0xe14
 972:	00 00 00 
    if(p->s.size >= nunits){
 975:	e9 42 ff ff ff       	jmp    8bc <malloc+0x2c>
 97a:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
        prevp->s.ptr = p->s.ptr;
 980:	8b 08                	mov    (%eax),%ecx
 982:	89 0a                	mov    %ecx,(%edx)
 984:	eb b9                	jmp    93f <malloc+0xaf>
