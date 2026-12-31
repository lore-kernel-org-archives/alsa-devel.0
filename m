Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D237D606A683
	for <alsa-devel@archiver.kernel.org>; Thu, 31 Dec 2026 09:35:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=o52+OLvU;
	dkim=pass (2048-bit key) header.d=molgen.mpg.de header.i=@molgen.mpg.de header.a=rsa-sha256 header.s=20260906 header.b=CiXh1IaQ
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id C22A66020B;
	Thu, 31 Dec 2026 10:34:56 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz C22A66020B
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1798709701;
	bh=qCtCPOqsHnNDSPh8zrRclcIjwQnQFPDoXJTGQqVEaEs=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Archive:List-Help:List-Owner:List-Post:List-Subscribe:
	 List-Unsubscribe:From;
	b=o52+OLvUqQfb1ViuAe33n6PhxGL29CQJxbYfOZ7us2PINT8ffJu8JB8+eXkn+4Gcx
	 dgpemk2DwJLOY6EC37EpXhytAZcWxAxs3YQLazNvKOj82qnxHCXTo51upQzTiDa1+x
	 ikrQn3Sfe1aMtIc491f43NEsj9QSgsHzwb5vSLng=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 28A16F80603; Thu, 31 Dec 2026 10:34:30 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id 00609F805F5;
	Thu, 31 Dec 2026 10:34:29 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 387EBF8053D; Thu, 31 Dec 2026 10:34:25 +0100 (CET)
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Spam-Level: 
X-Spam-Status: No, score=-7.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
Authentication-Results: alsa1.perex.cz; arc=none smtp.remote-ip=141.14.17.11
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1798709664;
	b=of39iHEscI6Xiv3m/LFVSSJPYwebcPsJukmulm0MF0iTUA1MTA+FYi69ApF14uQdNOip
	 vIeMX23rrSfHQg+eWKnJr16jF7W0gbA7xORecfuobVAa/yIvv+FCliXwjVC2gR3e7sqef
	 9reKb9sOgrrxk4Jnl7uzV+kYvL/Oq+/qsP2IzRq2ZmUgRo2VOuh5LSsPYuBPf4KO/sxi1
	 r6BzUT18w4SYx5hablYmF4N25WGwT7I9WishkUVheSjsUjiEwV8l/ACvbxWjnmMzNyV64
	 6dAaOcUfGNiANx8Y0UEHy/rpzEd+h8zQ3kq5nTJavg6ieUOaAk6IgArPgp0eCeF9jaw==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1798709664;
	h=Message-ID:Date:MIME-Version:Subject:To:From:DKIM-Signature;
	bh=qCtCPOqsHnNDSPh8zrRclcIjwQnQFPDoXJTGQqVEaEs=;
	b=pvr+VNnM/Xj5PI8q2Tb5x9T83Fbpel0+CxgMs57i8Ilp/fcu97f4DMFO+0kn0kGzt4UB
	 4SnYpakD1wVn5cR1vtBlqdTQ+xiPPCnSeJB4fZJNtBNnPMMMB4s3uasEmgSDyq2X+B8vu
	 lSLWwJWZXv7LW5KwzUI3rjKioTz7IivcQI7mXn/pK0AW1sZ28UaauHPEPgR2HbzRYx8Bb
	 Q7daD3lKYKiu3wtdvOGe942LGDDmB2wCtQ+f+0xE74vVF5v+TPqOVRQfeMtesMzkZPdQj
	 xrI9HghqKjHVEJPJNkbtqa0JPxz6DV3ITLfwcwv4kr06wW4SEHNivODgYKFBIZZA6eA==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	dkim=pass header.d=molgen.mpg.de header.i=@molgen.mpg.de header.a=rsa-sha256
 header.s=20260906 header.b=CiXh1IaQ;
	arc=none smtp.remote-ip=141.14.17.11
Received: from mx3.molgen.mpg.de (mx3.molgen.mpg.de [141.14.17.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest
 SHA256)
	(No client certificate requested)
	by alsa1.perex.cz (Postfix) with ESMTPS id 41BA6F804D6
	for <alsa-devel@alsa-project.org>; Thu, 31 Dec 2026 10:34:23 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz 41BA6F804D6
Authentication-Results: alsa1.perex.cz;
	dkim=pass (2048-bit key,
 unprotected) header.d=molgen.mpg.de header.i=@molgen.mpg.de
 header.a=rsa-sha256 header.s=20260906 header.b=CiXh1IaQ
Received: from [192.168.0.21] (ip-095-090-242-252.vkd79.pools.vodafone-ip.de
 [95.90.242.252])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest
 SHA256)
	(No client certificate requested)
	(Authenticated sender: pmenzel)
	by mx.molgen.mpg.de (Postfix) with ESMTPSA id B449C4C4DCD72F;
	Thu, 31 Dec 2026 10:34:21 +0100 (CET)
Content-Type: multipart/mixed; boundary="------------cPI00lpjpo8sz1bycGkeXcDZ"
Message-ID: <7d0e27c9-cc59-49c0-a27c-d3049cc605d6@molgen.mpg.de>
Date: Thu, 31 Dec 2026 10:34:21 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] seq: Reject reads that are not a multiple of the packet
 size
To: alsa-devel@alsa-project.org
Cc: Takashi Iwai <tiwai@suse.de>, Jaroslav Kysela <perex@perex.cz>
References: 
 <c33696cbb5b600ad55d072eda5ffe584237dcb5f.1798708976.git.pmenzel@molgen.mpg.de>
Content-Language: en-US
From: Paul Menzel <pmenzel@molgen.mpg.de>
In-Reply-To: 
 <c33696cbb5b600ad55d072eda5ffe584237dcb5f.1798708976.git.pmenzel@molgen.mpg.de>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=molgen.mpg.de;
 s=20260906;
	t=1798709661;
	h=from:from:subject:date:message-id:mime-version:content-type:content-transfer-encoding;
	bh=QWmnwibQJfZRVZbhifY2a63T5YA3qhNjbdAswUd3rvg=;
	b=CiXh1IaQVV0OuTJoTx6Cyi/yANNMLAviEOQmpuhwo7MAnQEp6/5p/dKQaeiL75/HDIuPZkwcx1Ct
	PqBGA8yTlcxY2nwsEfe+yiEp0fCGsxprzcp+nv78p1lzGYaAwJMg3qGSGhzDXkQoN9LmDLsE75HGog
	WSgrz0791Dzc5D3vji7jaMKPQ3RpR9LAUAZpEsImODzb73boa/kAp09jDqS2qU0VU9Qj5eon94V2lk
	DhxTHeGi2kHnCRswd4TGo47j8N7bAOCEogAviuSdahEdP6UnZ9zF9M0gSsKJQP4w0foHMyqxlWPY9C
	1ECtGhs25NlZoNHr6YwVP2c2wAr5j6Zw==
Message-ID-Hash: 5CNJQ45CD4XFVDAQITSUQVY4JUHW7GCQ
X-Message-ID-Hash: 5CNJQ45CD4XFVDAQITSUQVY4JUHW7GCQ
X-MailFrom: pmenzel@molgen.mpg.de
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
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/5CNJQ45CD4XFVDAQITSUQVY4JUHW7GCQ/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>

This is a multi-part message in MIME format.
--------------cPI00lpjpo8sz1bycGkeXcDZ
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Dear ALSA folks,


Attached is the reproducer seq-short-read.c mentioned in the patch 
notes. It overrides open(), ioctl() and read() to simulate /dev/snd/seq 
of a kernel without CONFIG_SND_SEQ_UMP and without commit 8765429279e7, 
so it needs neither sound hardware nor an affected kernel.

     gcc -Wall -o seq-short-read seq-short-read.c -lasound
     ./seq-short-read
  
  

Without the patch, it crashes with a segmentation fault. With the patch, 
it prints: 

  
  

     0 event(s) read, then: Input/output error 
  

  
  

The reproducer and this message were written by claude-opus-5-6, and 
reviewed by me.


Kind regards,

Paul
--------------cPI00lpjpo8sz1bycGkeXcDZ
Content-Type: text/x-csrc; charset=UTF-8; name="seq-short-read.c"
Content-Disposition: attachment; filename="seq-short-read.c"
Content-Transfer-Encoding: base64

Ly8gU1BEWC1MaWNlbnNlLUlkZW50aWZpZXI6IExHUEwtMi4xLW9yLWxhdGVyCi8qCiAqIFJl
cHJvZHVjZXI6IHNuZF9zZXFfZXZlbnRfaW5wdXQoKSBydW5zIG91dCBvZiBpdHMgaW5wdXQg
YnVmZmVyIGlmIHJlYWQoKQogKiByZXR1cm5zIGxlc3MgdGhhbiBvbmUgcGFja2V0LgogKgog
KiBTaW11bGF0ZXMgL2Rldi9zbmQvc2VxIGJ5IG92ZXJyaWRpbmcgb3BlbigpLCBpb2N0bCgp
IGFuZCByZWFkKCksIHNvIG5laXRoZXIKICogc291bmQgaGFyZHdhcmUgbm9yIGEgc3BlY2lh
bCBrZXJuZWwgaXMgbmVlZGVkLiAgQnkgZGVmYXVsdCBpdCBhY3RzIGxpa2UKICogTGludXgg
Ni41IHRvIDYuMTIuOCBidWlsdCB3aXRob3V0IENPTkZJR19TTkRfU0VRX1VNUDogVU1QIG1v
ZGUgaXMgYWNjZXB0ZWQsCiAqIGJ1dCBldmVudHMgYXJlIHN0aWxsIGRlbGl2ZXJlZCBhcyAy
OC1ieXRlIGxlZ2FjeSBldmVudHMuCiAqCiAqICAgZ2NjIC1XYWxsIC1vIHNlcS1zaG9ydC1y
ZWFkIHNlcS1zaG9ydC1yZWFkLmMgLWxhc291bmQKICogICAuL3NlcS1zaG9ydC1yZWFkIFtu
dW1iZXIgb2YgZXZlbnRzXSBbZXZlbnQgc2l6ZTogMjggb3IgMzJdIFttaWRpIHZlcnNpb25d
CiAqLwojaW5jbHVkZSA8ZXJybm8uaD4KI2luY2x1ZGUgPGZjbnRsLmg+CiNpbmNsdWRlIDxz
dGRhcmcuaD4KI2luY2x1ZGUgPHN0ZGlvLmg+CiNpbmNsdWRlIDxzdGRsaWIuaD4KI2luY2x1
ZGUgPHN0cmluZy5oPgojaW5jbHVkZSA8c3lzL2lvY3RsLmg+CiNpbmNsdWRlIDxzeXMvc3lz
Y2FsbC5oPgojaW5jbHVkZSA8dW5pc3RkLmg+CiNpbmNsdWRlIDxhbHNhL2Fzb3VuZGxpYi5o
PgoKc3RhdGljIGludCBzZXFfZmQgPSAtMTsKc3RhdGljIGludCBldmVudHMgPSAxOwpzdGF0
aWMgc2l6ZV90IGV2ZW50X3NpemUgPSBzaXplb2Yoc25kX3NlcV9ldmVudF90KTsKCnN0YXRp
YyBpbnQgZmFrZV9vcGVuKGNvbnN0IGNoYXIgKnBhdGgsIGludCBmbGFncywgbW9kZV90IG1v
ZGUpCnsKCWlmICghc3RyY21wKHBhdGgsICIvZGV2L3NuZC9zZXEiKSkKCQlyZXR1cm4gc2Vx
X2ZkID0gc3lzY2FsbChTWVNfb3BlbmF0LCBBVF9GRENXRCwgIi9kZXYvbnVsbCIsIE9fUkRX
Uik7CglyZXR1cm4gc3lzY2FsbChTWVNfb3BlbmF0LCBBVF9GRENXRCwgcGF0aCwgZmxhZ3Ms
IG1vZGUpOwp9CgojZGVmaW5lIERFRklORV9PUEVOKG5hbWUpIFwKaW50IG5hbWUoY29uc3Qg
Y2hhciAqcGF0aCwgaW50IGZsYWdzLCAuLi4pIFwKeyBcCgl2YV9saXN0IGFwOyBcCgltb2Rl
X3QgbW9kZSA9IDA7IFwKCWlmIChmbGFncyAmIE9fQ1JFQVQpIHsgXAoJCXZhX3N0YXJ0KGFw
LCBmbGFncyk7IFwKCQltb2RlID0gdmFfYXJnKGFwLCBpbnQpOyBcCgkJdmFfZW5kKGFwKTsg
XAoJfSBcCglyZXR1cm4gZmFrZV9vcGVuKHBhdGgsIGZsYWdzLCBtb2RlKTsgXAp9CkRFRklO
RV9PUEVOKG9wZW4pCkRFRklORV9PUEVOKG9wZW42NCkKCmludCBpb2N0bChpbnQgZmQsIHVu
c2lnbmVkIGxvbmcgcmVxLCAuLi4pCnsKCXZhX2xpc3QgYXA7Cgl2b2lkICphcmc7CgoJdmFf
c3RhcnQoYXAsIHJlcSk7CglhcmcgPSB2YV9hcmcoYXAsIHZvaWQgKik7Cgl2YV9lbmQoYXAp
OwoJaWYgKGZkICE9IHNlcV9mZCkKCQlyZXR1cm4gc3lzY2FsbChTWVNfaW9jdGwsIGZkLCBy
ZXEsIGFyZyk7CglpZiAoX0lPQ19OUihyZXEpID09IDB4MDApCQkvKiBQVkVSU0lPTiAqLwoJ
CSooaW50ICopYXJnID0gKDEgPDwgMTYpIHwgNDsJLyogMS4wLjQgKi8KCWVsc2UgaWYgKF9J
T0NfTlIocmVxKSA9PSAweDAxKQkJLyogQ0xJRU5UX0lEICovCgkJKihpbnQgKilhcmcgPSAx
Mjg7CglyZXR1cm4gMDsJCQkJLyogYWNjZXB0IGV2ZXJ5dGhpbmcgZWxzZSAqLwp9Cgpzc2l6
ZV90IHJlYWQoaW50IGZkLCB2b2lkICpidWYsIHNpemVfdCBjb3VudCkKewoJc2l6ZV90IGRv
bmUgPSAwOwoKCWlmIChmZCAhPSBzZXFfZmQpCgkJcmV0dXJuIHN5c2NhbGwoU1lTX3JlYWQs
IGZkLCBidWYsIGNvdW50KTsKCWlmICghZXZlbnRzKSB7CgkJZXJybm8gPSBFQUdBSU47CgkJ
cmV0dXJuIC0xOwoJfQoJZm9yICg7IGV2ZW50cyAmJiBjb3VudCAtIGRvbmUgPj0gZXZlbnRf
c2l6ZTsgZXZlbnRzLS0sIGRvbmUgKz0gZXZlbnRfc2l6ZSkgewoJCW1lbXNldCgoY2hhciAq
KWJ1ZiArIGRvbmUsIDAsIGV2ZW50X3NpemUpOwoJCSooKHVuc2lnbmVkIGNoYXIgKilidWYg
KyBkb25lKSA9IFNORF9TRVFfRVZFTlRfQ0xJRU5UX1NUQVJUOwoJfQoJcmV0dXJuIGRvbmU7
Cn0KCmludCBtYWluKGludCBhcmdjLCBjaGFyICphcmd2W10pCnsKCWludCBleHBlY3RlZCwg
dmVyc2lvbiA9IFNORF9TRVFfQ0xJRU5UX1VNUF9NSURJXzJfMDsKCXNuZF9zZXFfZXZlbnRf
dCAqZXY7CglzbmRfc2VxX3QgKnNlcTsKCWludCBlcnIsIG4gPSAwOwoKCWlmIChhcmdjID4g
MSkKCQlldmVudHMgPSBhdG9pKGFyZ3ZbMV0pOwoJaWYgKGFyZ2MgPiAyKQoJCWV2ZW50X3Np
emUgPSBhdG9pKGFyZ3ZbMl0pOwoJaWYgKGFyZ2MgPiAzKQoJCXZlcnNpb24gPSBhdG9pKGFy
Z3ZbM10pOwoJZXhwZWN0ZWQgPSBldmVudHM7CgoJZXJyID0gc25kX3NlcV9vcGVuKCZzZXEs
ICJodyIsIFNORF9TRVFfT1BFTl9EVVBMRVgsIFNORF9TRVFfTk9OQkxPQ0spOwoJaWYgKGVy
ciA8IDApIHsKCQlmcHJpbnRmKHN0ZGVyciwgIm9wZW46ICVzXG4iLCBzbmRfc3RyZXJyb3Io
ZXJyKSk7CgkJcmV0dXJuIDI7Cgl9CgllcnIgPSBzbmRfc2VxX3NldF9jbGllbnRfbWlkaV92
ZXJzaW9uKHNlcSwgdmVyc2lvbik7CglpZiAoZXJyIDwgMCkgewoJCWZwcmludGYoc3RkZXJy
LCAic2V0IE1JREkgdmVyc2lvbjogJXNcbiIsIHNuZF9zdHJlcnJvcihlcnIpKTsKCQlyZXR1
cm4gMjsKCX0KCXdoaWxlICgoZXJyID0gc25kX3NlcV9ldmVudF9pbnB1dChzZXEsICZldikp
ID4gMCkgewoJCWlmICgrK24gPiBleHBlY3RlZCkgewoJCQlwcmludGYoIkJVRzogZ290IG1v
cmUgdGhhbiB0aGUgJWQgZXZlbnQocykgc2VudCwgY29udGludWluZyB1bnRpbCB0aGUgY3Jh
c2hcbiIsCgkJCSAgICAgICBleHBlY3RlZCk7CgkJCWZmbHVzaChzdGRvdXQpOwoJCQlleHBl
Y3RlZCA9IDEgPDwgMzA7CgkJfQoJfQoJcHJpbnRmKCIlZCBldmVudChzKSByZWFkLCB0aGVu
OiAlc1xuIiwgbiwgc25kX3N0cmVycm9yKGVycikpOwoJc25kX3NlcV9jbG9zZShzZXEpOwoJ
cmV0dXJuIDA7Cn0K

--------------cPI00lpjpo8sz1bycGkeXcDZ--
