Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C159606A31D
	for <alsa-devel@archiver.kernel.org>; Thu, 17 Dec 2026 22:14:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=PCym5oiJ
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id 5D99A601F4;
	Thu, 17 Dec 2026 23:14:23 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz 5D99A601F4
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1797545673;
	bh=NFmVxj97oOCBm6eH3jgQTejwjmI8BhSTcenH7F8Mu+k=;
	h=From:To:In-Reply-To:References:Subject:Date:List-Id:List-Archive:
	 List-Help:List-Owner:List-Post:List-Subscribe:List-Unsubscribe:
	 From;
	b=PCym5oiJqHsajw64ehyOD6U1z5ijr065ehNczxa4y4PLOaFUIeRRtAjXmVFQTYQ5V
	 ETw+oZ6QfqZOFsbgqP3Hw0NUgR/t1GGiHI8g7WYx49OtxUTYBP6YhceIyZI6Duhgrj
	 3hzEPrqMUoNCtQNdIVyVGVZlURKSeBWLz1XHh8Cs=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 1C792F806D6; Thu, 17 Dec 2026 23:13:24 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id B077EF806C6;
	Thu, 17 Dec 2026 23:13:24 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 38458F806B3; Thu, 17 Dec 2026 23:13:20 +0100 (CET)
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Spam-Level: 
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
Authentication-Results: alsa1.perex.cz; arc=none smtp.remote-ip=45.14.194.44
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1797545598;
	b=ZXCfdH3n+IRB6ltRpaYhwU2VZBSGCO/updLeaAtDaOnW+CBdkTD8fmwurO1cFYyMYhL/
	 pd3TYshUsieGnMURxQoGPJfS50sIIaeuO3sDa3kgb2Y0PtNwR1PNyj2moUVhZA7GYAIXx
	 FQgd7OaDSCyMDKa3XxmtrSbFh8Px9AupufQJgAnwHR1KPXDqKiZR4hmX5zMjOkj76F6LE
	 noTcS6bd3K7Iv+CDjUPtzuQJFx6BktPGJRJxgJZK6iKqBRe4Zea2k7WWmLEQI1MG9JQOd
	 EPg74e4EhkbnpZIprTcLIkdtLOz/EHfBMdRXHOyfl7XZDprYZZV++O7KR2g1oLM6u1A==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1797545598;
	h=MIME-Version:From:To:Message-Id:Subject;
	bh=NFmVxj97oOCBm6eH3jgQTejwjmI8BhSTcenH7F8Mu+k=;
	b=EQe+Q87dmqr5v/hYFx0v1qnSqsen2Dor01d0Yxu5YWk8kcRTUpBejcFcUfcEB9k80p8n
	 4L73kx70jqZl24oQ1fKaKL8FJnOcbgffkqocWW9Yn19YYLE/tkrhEH7GXlGCUzjA+Y7Ck
	 894/nah2eBbTGOuC/qIYE03P2OhPYOBrj4IkrBBaK1MarZpMAHayA4WID+0W5fAIGYses
	 RZfV0P9nTbaw/go6fH2PeS7f5rrT3/9K3hmmHlKqlgBBNnm3p5jYuknYSsxqCJHsM6ZBM
	 ogVvu42JCa9OW24wRmVAm0XgQnUq+5O0/6/V5odJbiIIQI4f+hWqD+ZbWwo2o8sab3g==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	arc=none smtp.remote-ip=45.14.194.44
Received: from webhooks-bot.alsa-project.org (vmi2259423.contaboserver.net
 [45.14.194.44])
	by alsa1.perex.cz (Postfix) with ESMTP id 29BABF805D9
	for <alsa-devel@alsa-project.org>; Thu, 17 Dec 2026 23:13:17 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz 29BABF805D9
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
From: GitHub pull_request - opened <github@alsa-project.org>
To: alsa-devel@alsa-project.org
Message-Id: <18f22a325f793f00-webhooks-bot@alsa-project.org>
In-Reply-To: <alsa-project/alsa-lib/pr/551@alsa-project.org>
References: <alsa-project/alsa-lib/pr/551@alsa-project.org>
Subject: pcm: softvol: fix swapped src/dst steps for S24 formats
Date: Thu, 17 Dec 2026 23:13:20 +0100 (CET)
Message-ID-Hash: XZB4POGHBZVUD375ZR5GYF2NL4GOISW5
X-Message-ID-Hash: XZB4POGHBZVUD375ZR5GYF2NL4GOISW5
X-MailFrom: github@alsa-project.org
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; header-match-alsa-devel.alsa-project.org-0;
 header-match-alsa-devel.alsa-project.org-1; emergency; member-moderation;
 nonmember-moderation; administrivia; implicit-dest; max-recipients; max-size;
 news-moderation; no-subject; digests; suspicious-header
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: "Alsa-devel mailing list for ALSA developers -
 http://www.alsa-project.org" <alsa-devel.alsa-project.org>
Archived-At: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/XZB4POGHBZVUD375ZR5GYF2NL4GOISW5/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>

alsa-project/alsa-lib pull request #551 was opened from hood:

The S24_LE and S24_3LE loops in softvol advance `src` by `dst_step` and `dst` by `src_step`. S16/S32 go through `CONVERT_AREA`, which gets it right, so it looks like a copy-paste slip from 2006 that got copied again when S24_LE was added.

It's harmless as long as both sides have the same layout, which is the usual case, so nobody noticed. But when the steps differ, e.g. softvol on top of a `multi` slave where each slave buffer has its own step, softvol reads the wrong samples and writes past the end of the slave buffer.

I ran `softvol_convert_stereo_vol()` with a 4ch interleaved source into two stereo buffers (the layout `multi` hands out). On master almost every sample is wrong and ASan reports a stack-buffer-overflow in `softvol_convert_stereo_vol`. With this patch the output matches the reference and nothing is written out of bounds. Builds clean with `-Wall -W`.

<details><summary>harness</summary>

```c
/* softvol S24 with different src/dst steps: 4ch interleaved client into two
 * stereo slave buffers, i.e. the layout a "multi" slave hands to softvol */
#include "pcm_softvol.c"
#define FR 64
#define CH 4
static int s24_3(const unsigned char *p){ return p[0] | (p[1]<<8) | (((signed char*)p)[2]<<16); }
static int run(snd_pcm_format_t fmt, int cur){
  int w = fmt==SND_PCM_FORMAT_S24_3LE ? 3 : 4;
  unsigned char src[FR*CH*4], dst[2][FR*2*4 + 64];
  for (int i=0;i<FR*CH;i++){ int v=(i*7919)%0x7fffff - 0x3fffff; if(w==3){src[i*3]=v;src[i*3+1]=v>>8;src[i*3+2]=v>>16;} else ((int*)src)[i]=v & 0xffffff; }
  memset(dst,0xAA,sizeof(dst));
  snd_pcm_channel_area_t sa[CH], da[CH];
  for (int c=0;c<CH;c++){ sa[c].addr=src; sa[c].first=c*w*8; sa[c].step=CH*w*8;
    da[c].addr=dst[c/2]; da[c].first=(c%2)*w*8; da[c].step=2*w*8; }
  unsigned int table[256]; for(int i=0;i<256;i++) table[i]= i==255?0xffff:i*200;
  snd_pcm_softvol_t svol; memset(&svol,0,sizeof(svol));
  svol.sformat=fmt; svol.max_val=255; svol.zero_dB_val=0; svol.dB_value=table; svol.cur_vol[0]=svol.cur_vol[1]=cur;
  softvol_convert_stereo_vol(&svol, da, 0, sa, 0, CH, FR);
  int bad=0, guard=0;
  for (int c=0;c<CH;c++) for (int f=0;f<FR;f++){
    int in, out;
    if (w==3){ in=s24_3(src+(f*CH+c)*3); out=s24_3(dst[c/2]+(f*2+c%2)*3); }
    else { in=(((int*)src)[f*CH+c]<<8)>>8; out=((int*)dst[c/2])[f*2+c%2]; }
    int exp = cur==255 ? in : MULTI_DIV_24(in, table[cur]);
    if (w==4 && cur==255) exp=((int*)src)[f*CH+c];
    if (out!=exp) bad++;
  }
  for (int b=0;b<2;b++) for (int i=FR*2*w;i<FR*2*w+64;i++) if (dst[b][i]!=0xAA) guard++;
  printf("%-8s vol=%3d: wrong samples %3d/%d, bytes written past dst buffers %d\n", snd_pcm_format_name(fmt), cur, bad, FR*CH, guard);
  return bad||guard;
}
int main(void){ int r=0; r|=run(SND_PCM_FORMAT_S24_3LE,200); r|=run(SND_PCM_FORMAT_S24_3LE,255); r|=run(SND_PCM_FORMAT_S24_LE,200); r|=run(SND_PCM_FORMAT_S24_LE,255); return r; }
```

```
master:
S24_3LE  vol=200: wrong samples 254/256, bytes written past dst buffers 68
S24_3LE  vol=255: wrong samples 254/256, bytes written past dst buffers 68
S24_LE   vol=200: wrong samples 254/256, bytes written past dst buffers 64
S24_LE   vol=255: wrong samples 254/256, bytes written past dst buffers 64

this PR:
S24_3LE  vol=200: wrong samples   0/256, bytes written past dst buffers 0
S24_3LE  vol=255: wrong samples   0/256, bytes written past dst buffers 0
S24_LE   vol=200: wrong samples   0/256, bytes written past dst buffers 0
S24_LE   vol=255: wrong samples   0/256, bytes written past dst buffers 0
```

</details>

Request URL   : https://github.com/alsa-project/alsa-lib/pull/551
Patch URL     : https://github.com/alsa-project/alsa-lib/pull/551.patch
Repository URL: https://github.com/alsa-project/alsa-lib
