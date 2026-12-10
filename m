Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33A17606A31A
	for <alsa-devel@archiver.kernel.org>; Thu, 10 Dec 2026 11:31:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=mXEEfyeA;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=mail.ustc.edu.cn header.i=@mail.ustc.edu.cn header.a=rsa-sha256 header.s=dkim header.b=Q03FSCiC
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id 4ADF360248;
	Thu, 10 Dec 2026 12:31:06 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz 4ADF360248
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1796902276;
	bh=vCcUyH4FgWcmykEKUsAcZaxod6W+LRbGzMkW2TKqeco=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References:List-Id:
	 List-Archive:List-Help:List-Owner:List-Post:List-Subscribe:
	 List-Unsubscribe:From;
	b=mXEEfyeATYH9iqVyl+YtwT9O7MxkNPdIwnfFtJUqXotBtF5M1BXfStfPT4HafWScL
	 0sAKtYFJomvsamMgCF5gDPfBHLBMg2lfvebjkz1RVOIWpFqA5G18iWFzy7hOS2cd+V
	 2oV/jS78tS6znMb/BeOSenIUegBX03+ppziAspxw=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id E4A30F806C6; Thu, 10 Dec 2026 12:30:39 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id 4C56EF806C6;
	Thu, 10 Dec 2026 12:30:39 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 04095F804D6; Thu, 10 Dec 2026 12:30:34 +0100 (CET)
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Spam-Level: 
X-Spam-Status: No, score=-4.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
Authentication-Results: alsa1.perex.cz; arc=none smtp.remote-ip=202.38.64.46
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1796902229;
	b=awvorf/j8DQqB+OyDV3ZCjudmsw/E5erGL35isZ2Rxz3ZLUCVBMg29j3GO2vcAx3696W
	 pYolC/2g2kYkrSq6MLSwE6qbhONWQIr4qKhtBr/KVzmKCtz5sVdxvfZqxgO0Dq1cfUjbM
	 807usDTCu+u+dSzLM9mTvzGwcrKdTklfVrCfkR6IOFvi2LwNscUYz/1dftkCX3XJYMubu
	 3+8Ci82ESfhtaekXDxNqhQDsoMXeRYwYnrbiUPGqucs4lU4DgA1kd8mUHDKYJLUqYmfru
	 NpEzbEhhd2EgLzdUqnCKRWvG/sr9kDrKJbkD75redXf8Q3bl1qKFihKAErScKwY8g9g==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1796902229;
	h=DKIM-Signature:Date:From:To:Subject:MIME-Version:Message-ID;
	bh=vCcUyH4FgWcmykEKUsAcZaxod6W+LRbGzMkW2TKqeco=;
	b=PLN81DXxDxC/wthTL8qWW+pL4rVb9xgVLk570pMzRFy03fWIqFj6brQtjR6SpCIgtinh
	 GdrxmyEEZYtJ1OfYbjghvzBBtZP9VNCdjEzMMK+oBc/w/iXi1oa91BVmElZqAD4lGBiw1
	 PbTbhwH+3qE1dvsHUV5eN6Rtw0Go3qt2tRdEIWmKa1nhyVR6c/eKWHLtDeBt8oxVTVQuQ
	 dNwjqPokA6TEqP/CPzFJiHYRd/WdO7yN78QEobT5PJnnuw8ItoNcI1fl3+RcFTcc5SP76
	 sOjCs7kKkVHJ+CzwfWPwUcG6PR43Bub0FQwQKgsB+bg+vypS+atR2WCx3G2vqP0y2Rw==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	dkim=fail reason="signature verification failed" header.d=mail.ustc.edu.cn
 header.i=@mail.ustc.edu.cn header.a=rsa-sha256 header.s=dkim
 header.b=Q03FSCiC;
	arc=none smtp.remote-ip=202.38.64.46
Received: from ustc.edu.cn (smtp.ustc.edu.cn [202.38.64.46])
	by alsa1.perex.cz (Postfix) with ESMTP id E633BF8001D
	for <alsa-devel@alsa-project.org>; Thu, 10 Dec 2026 12:30:25 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz E633BF8001D
Authentication-Results: alsa1.perex.cz;
	dkim=fail reason="signature verification failed" (1024-bit key,
 unprotected) header.d=mail.ustc.edu.cn header.i=@mail.ustc.edu.cn
 header.a=rsa-sha256 header.s=dkim header.b=Q03FSCiC
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=mail.ustc.edu.cn; s=dkim; h=Received:Date:From:To:Cc:Subject:
	In-Reply-To:References:Content-Transfer-Encoding:Content-Type:
	MIME-Version:Message-ID; bh=Bj5Vybaa3sFp89HXnl/zkS/X/RVhf713+wVw
	UwcZyaY=; b=Q03FSCiCBCOWHcoPRlnhnQXTa9qrhvrrJObuSNlI8ovsA4Hem/pE
	hOSgXAkNYSg4LbEcphn1BqZnJ9NJtNA7iFJEDP+rFQyT7QtnOFrCqWo35IdO0F39
	O/PgFguLCAX5mIvpB9bYJEiGsIaRWhMfaC9BUzrGjNSHlz+QRGFLS9k=
Received: from xiaqinghuan$mail.ustc.edu.cn ( [114.214.183.134] ) by
 ajax-webmail-mailweb2024 (Coremail) ; Thu, 10 Dec 2026 19:30:16 +0800
 (GMT+08:00)
Date: Thu, 10 Dec 2026 19:30:16 +0800 (GMT+08:00)
X-CM-HeaderCharset: UTF-8
From: "Qianhui Xu" <xiaqinghuan@mail.ustc.edu.cn>
To: "Marco Giunta" <marco_giunta@outlook.it>
Cc: alsa-devel@alsa-project.org, broonie@kernel.org, conor+dt@kernel.org,
	devicetree@vger.kernel.org, krzk+dt@kernel.org, lgirdwood@gmail.com,
	linux-kernel@vger.kernel.org, linux-sound@vger.kernel.org,
	perex@perex.cz, robh@kernel.org, tiwai@suse.com
Subject: Re: Re: [PATCH v3 2/2] ASoC: codecs: aw88461: add the Awinic
 AW88461 speaker amplifier driver
X-Priority: 3
X-Mailer: Coremail Webmail Server Version 2024.3-cmXT6 build
 20250609(354f7833) Copyright (c) 2002-2026 www.mailtech.cn ustccn
In-Reply-To: 
 <SN6PR19MB2303BE70EF56956DF8D4BC70FC542@SN6PR19MB2303.namprd19.prod.outlook.com>
References: <179688834419.884897.12892276800127849329@mail.ustc.edu.cn>
 <SN6PR19MB2303BE70EF56956DF8D4BC70FC542@SN6PR19MB2303.namprd19.prod.outlook.com>
Content-Transfer-Encoding: base64
Content-Type: text/plain; charset=UTF-8
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-ID: <730ae763.93068.1a25fb7e213.Coremail.xiaqinghuan@mail.ustc.edu.cn>
X-Coremail-Locale: zh_TW
X-CM-TRANSID: 3ZYKCgDXRZpIjRprTOUWAA--.56178W
X-CM-SenderInfo: 50ld1x5qjk3t3q6ptxnoox23vfohv3gofq/1tbiARERB2sZ5KQ81g
	BesA
X-Coremail-Antispam: 1Ur529EdanIXcx71UUUUU7IcSsGvfJ3iIAIbVAYjsxI4VWxJw
	CS07vEb4IE77IF4wCS07vE1I0E4x80FVAKz4kxMIAIbVAFxVCaYxvI4VCIwcAKzIAtYxBI
	daVFxhVjvjDU=
Message-ID-Hash: 3T6TWH5KWMQN2KP6RRLUNVEJBUOHTBJF
X-Message-ID-Hash: 3T6TWH5KWMQN2KP6RRLUNVEJBUOHTBJF
X-MailFrom: xiaqinghuan@mail.ustc.edu.cn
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
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/3T6TWH5KWMQN2KP6RRLUNVEJBUOHTBJF/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>

dW5kZXJzdG9vZCxpJ2xsIGtlZXAgaXQgYnJpZWYgYW5kIGNvbmNpc2UsYW5kIGNoZWNrIHRoZSBk
cmFmdCB0d2ljZSBiZWZvcmUgc2VuZGluZy50aGFuayBhZ2FpbiBmb3IgeW91ciBlbmdhZ2VtZW50
IGFuZCBwYXRpZW5jZQoKMjAyNi0xMi0xMCAxNzo1Nzo1NiAiTWFyY28gR2l1bnRhIiA8bWFyY29f
Z2l1bnRhQG91dGxvb2suaXQ+IOWvq+mBk++8mgo+IEhpIFFpYW5odWksIGdvb2QgdG8ga25vdyB3
ZSBhZ3JlZS4gQSBmZXcgcmVtYXJrcy4NCj4gDQo+IDEuIFlvdSBtZW50aW9uZWQgdXNpbmcgZGV2
bV9yZWd1bGF0b3JfZ2V0X2VuYWJsZV9vcHRpb25hbCgpIGZvciBkdmRkLg0KPiBVc2UgZGV2bV9y
ZWd1bGF0b3JfZ2V0X2VuYWJsZSgpIGluc3RlYWQsIGFzIGF3ODgyNjEgZG9lcy4gRFZERCBpcyBh
bHdheXMNCj4gcHJlc2VudCBvbiB0aGlzIGNoaXA7IHRoZSBvcHRpb25hbCB2YXJpYW50IGlzIGZv
ciBib2FyZHMgd2hlcmUgaXQgbWF5IGJlDQo+IGFic2VudC4NCj4gDQo+IDIuIElmIHlvdSBtYWtl
IHJlc2V0LWdwaW9zIG9wdGlvbmFsIGluIHRoZSBiaW5kaW5nLCBzd2l0Y2ggdG8NCj4gZGV2bV9n
cGlvZF9nZXRfb3B0aW9uYWwoKSBmb3IgYW1wLT5yZXNldCBmb3IgY29uc2lzdGVuY3ksIHNpbWls
YXJseSB0bw0KPiBhdzg4Mzk5LiBUaGVuIHlvdSBjYW4gZS5nLiBza2lwIHRoZSByZXNldCB0b2dn
bGUgYW5kIGl0cyBzbGVlcCBkZWxheXMgd2hlbg0KPiB0aGUgcmVzZXQgR1BJTyBpcyBhYnNlbnQs
IGFzIGF3ODgzOTkgZG9lcy4NCj4gDQo+IDMuIEZpbmFsbHksIGFub3RoZXIgY29tbWVudCBhYm91
dCBBSSB1c2FnZS4gSSdtIG5vdCBhbiBhbnRpLUFJIHBlcnNvbjoNCj4gaXQncyBhIHVzZWZ1bCB0
b29sIGFuZCBJIHVzZSBpdCBteXNlbGYuIEJ1dCB5b3UgY2xlYXJseSByZXBsaWVkIHRvIG1lDQo+
IGJ5IGNvcHktcGFzdGluZyB5b3VyIGFnZW50J3Mgb3V0cHV0OiBJIGNhbid0IGhlbHAgYnV0IG5v
dGljZSBteSAqZXhhY3QqDQo+IHdvcmRpbmcgcGFycm90ZWQgYmFjaywgYW5kIHRoZSBjbGFzc2lj
IExMTSAieW91J3JlIHJpZ2h0IiBtdWx0aXBsZSB0aW1lcy4NCj4gWW91ciByZXBsaWVzIHJlYWQg
bGlrZSBhIGNoYXRib3QgdmFsaWRhdGluZyBpdHMgdXNlciwgbm90IGFuIGFjdHVhbCBodW1hbg0K
PiBlbmdhZ2luZyB3aXRoIGEgcmV2aWV3Lg0KPiBQbGVhc2UgZG9uJ3QgdHJlYXQgbWUgbGlrZSBT
YXNoaWtvLiBVbmxpa2UgdGhlIGJvdCwgSSBzcGVudCBob3VycyBvZiBteQ0KPiBmcmVlIHRpbWUg
b24gdGhpcyByZXZpZXc6IEkgY3Jvc3MtY29tcGFyZWQgbXVsdGlwbGUgZGF0YXNoZWV0cywNCj4g
dXBzdHJlYW0gYW5kIGRvd25zdHJlYW0gZHJpdmVycywgYW5kIHdlbnQgdGhyb3VnaCB0aGUgY29t
bWl0IGhpc3RvcnkNCj4gYW5kIExLTUwgZm9yIHJlbGV2YW50IHByZWNlZGVudHMuDQo+IFlvdSBh
bHJlYWR5IGFkbWl0dGVkIHRoZXJlIGlzIG5vIHNvdXJjZSBmb3IgdGhlIHJlZ2lzdGVyIHdoaXRl
bGlzdCwNCj4gd2hpY2ggbWVhbnMgaXQgd2FzIGludmVudGVkLCBpLmUuIEFJIGhhbGx1Y2luYXRp
b24gdGhhdCB3ZW50IHVucmV2aWV3ZWQ7DQo+IGFuZCB0aGUgSTJTRU4vSTJTU1IgbWl4LXVwIGNv
dWxkIGhhdmUgYmVlbiBjYXVnaHQgYnkgcmVhZGluZyB0aGUNCj4gZGF0YXNoZWV0LCB3aGljaCBh
bnkgcmVjZW50IG1vZGVsIGNhbiBwYXJzZSBmcm9tIHRoZSBQREYuIFNvIEknbQ0KPiB3b25kZXJp
bmcgZXhhY3RseSBob3cgeW91IHVzZWQgQUksIGFuZCBtb3JlIGltcG9ydGFudGx5IGhvdyB5b3Us
IGluDQo+IHlvdXIgb3duIHdvcmRzLCAicmV2aWV3ZWQgZXZlcnkgbGluZSBhbmQgY2hlY2tlZCBl
dmVyeSBjbGFpbSIuDQo+IEknbSBhbHNvIHN1cnByaXNlZCBieSB0aGUgYXBwcm9hY2ggaXRzZWxm
OiBJIHdvdWxkIGhhdmUgZXhwZWN0ZWQgeW91IHRvDQo+IHVzZSBBSSB0byBwb3J0IHRoZSB1cHN0
cmVhbSBhdzg4MjYxIGRyaXZlciAod2l0aCBhdzg4Mnh4IGFzIGEgcmVmZXJlbmNlKQ0KPiByYXRo
ZXIgdGhhbiB0byB3cml0ZSBhIG5ldyBkcml2ZXIgZnJvbSBzY3JhdGNoLiBUaGlzIGlzbid0IHdy
b25nIHBlciBzZTsNCj4gaXQgc2ltcGx5IG1lYW5zIHRoYXQgbm93IHRoZXJlIGFyZSBzZXZlcmFs
IHRoaW5ncyB0byBmaXggdGhhdCBjb3VsZCBoYXZlDQo+IGJlZW4gY29ycmVjdCBmcm9tIHRoZSBz
dGFydC4NCj4gT2YgY291cnNlIHlvdSBkb24ndCBvd2UgbWUgKG9yIGFueW9uZSBlbHNlIGluIHRo
ZSBrZXJuZWwgY29tbXVuaXR5KQ0KPiBhbnl0aGluZywgYnV0IHRoZSBjb252ZXJzZSBpcyBhbHNv
IHRydWU6IGlmIGZ1dHVyZSByZXBsaWVzIHJlYWQgbGlrZQ0KPiB0aGlzIG9uZSwgSSB3b24ndCBz
cGVuZCBtb3JlIHRpbWUgcmV2aWV3aW5nIHlvdXIgcGF0Y2hlcy4NCj4gSWYgSSdtIHdyb25nIGlu
IGFueSBwYXJ0IG9mIHRoZSBhYm92ZSBhc3Nlc3NtZW50LCBvZiBjb3Vyc2UgZmVlbCBmcmVlIHRv
DQo+IGNvcnJlY3QgbWUuIFBsZWFzZSBrbm93IHRoYXQgdGhpcyBpc24ndCBtZWFudCBhcyBhIHBl
cnNvbmFsIGF0dGFjayBvciBhcw0KPiBhIHdheSB0byBkaW1pbmlzaCB5b3VyIGVmZm9ydHMsIGp1
c3QgYW4gYXR0ZW1wdCBhdCBhbiBob25lc3QgY29udmVyc2F0aW9uLg0KPiANCj4gQmVzdCByZWdh
cmRzLA0KPiBNYXJjbw0K
