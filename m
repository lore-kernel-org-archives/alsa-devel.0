Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C47E606A325
	for <alsa-devel@archiver.kernel.org>; Wed,  2 Dec 2026 10:38:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=c/V8onKC;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=M4qr+Ppa
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id 43CB8602DF;
	Wed,  2 Dec 2026 11:38:40 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz 43CB8602DF
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1796207930;
	bh=YoIhPkfY48WZMPRYM1MenqLwBiOlVhGXjDz2DFzJMIc=;
	h=From:Date:Subject:To:Cc:List-Id:List-Archive:List-Help:List-Owner:
	 List-Post:List-Subscribe:List-Unsubscribe:From;
	b=c/V8onKC5wmMnxWBMhmf4w1Cg7BBenRcB1HJ38s+nPqZVenNGjG5Wv54u/0P+Oc3V
	 Mpn3st6nSlo3hk3Dlv+8ON3Eq+GVTTlet6l4q+fuiMyHR/nEZJsF34/z2idTHt+ZY4
	 gTdIzLsJ8swB/QczrktPYREFWZtzYU+7CnFMFiD4=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id C5B2DF89741; Wed,  2 Dec 2026 11:33:15 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id 75DFBF89766;
	Wed,  2 Dec 2026 11:33:15 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id A35ADF805A8; Fri, 27 Nov 2026 19:57:57 +0100 (CET)
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Spam-Level: 
X-Spam-Status: No, score=-0.9 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
Authentication-Results: alsa1.perex.cz;
 arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.215.175
ARC-Seal: i=2; d=alsa-project.org; s=arc; a=rsa-sha256; cv=pass; t=1795805873;
	b=JshKWDO+BZCxM/uti5vGcEA2VWOuL+bRU1oZ2W2Bmb57+WCYAaMchiYE9RnMoqsCacGC
	 mNSh1FO0E9qMmyNg84PeUTIAIg7vJ6zBj8E138b/n3gmN82/V8LilEQB6DvyBQtkfpEwW
	 wYUxn24p86IKISnxq57w5ObUAfUUflYvWROF+VXdXRzRWuHMnxLLJ4XPXxQS3li/SavaG
	 4J4gwsmVzyoLBWZ+s9ZRUGUfTwc/plTLbPiJ+ztyUcMcba17CRgLwxhjCIM4udyspzSey
	 txMlfuRUSRgLSc74AykaDT9rv18mGXRqtNEZQUIdesyd1YCoasJJ4ujs+O+5Bn6HJIw==
ARC-Message-Signature: i=2; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1795805873;
	h=DKIM-Signature:MIME-Version:From:Date:Message-ID:Subject:To;
	bh=VPpHO8Za9vk3lF1XVMCTimcFu7ufr9wxWwzDUvtzIrs=;
	b=bJCFK5VdsLQa06CSOhSmpfJTZd7pD4C1mYbrBsIhL+wM5Ek76x6fkKFDc9eBFKvxlJjT
	 GFGzEdGQhGDG9bFDavQjcTCRmtyUL3dil+YsDpP84eGQlxoskpZqcpGmAiWZVe5zUu/ah
	 pGHMRWGNZdPtKpoaiiLPuaIOoOYkyou81yLqX6itrkzvx47nglpb7Ssm3uzxxF8eMTA+n
	 IHiFycUP/mjlfIsHCElhcJ6aGca/EygE3maScHV1+bUgn2C27YP4nHmrjLw9vOjNu2sUt
	 pYChVWkzNkzL9L1XYXq56eQqAiAAvZXw2lanm2Apd5jalMwy/k6dUFSFiDq7RsDNeGg==
ARC-Authentication-Results: i=2; alsa1.perex.cz;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=M4qr+Ppa;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.215.175
Received: from mail-pg1-f175.google.com (mail-pg1-f175.google.com
 [209.85.215.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest
 SHA256)
	(No client certificate requested)
	by alsa1.perex.cz (Postfix) with ESMTPS id F37F1F80095
	for <alsa-devel@alsa-project.org>; Fri, 27 Nov 2026 19:57:51 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz F37F1F80095
Authentication-Results: alsa1.perex.cz;
	dkim=pass (2048-bit key,
 unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=M4qr+Ppa
Received: by mail-pg1-f175.google.com with SMTP id
 41be03b00d2f7-cdb1199bfd8so3923543a12.1
        for <alsa-devel@alsa-project.org>;
 Fri, 27 Nov 2026 10:57:51 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1795805870; cv=none;
        d=google.com; s=arc-20260327;
        b=pjOytO1G9ucUIQtih/VFnsD0ChdrpnjNWYJysY0iAuKF8JPRinSH7D6qiEpVaDzf9r
         Sh70CuFgJCJpw3/fzPFxK6jv0z0eO4hXHQd+25sCai50eY15n7razt+W99urQKYnMH+j
         8wT6CPiwcP8YHJ/5kKh5wzUJRa128j80ZsHHplZCdqwSA3e5SMlI+XdOiumJVAJV2COQ
         zFfTJoEO6wia2XhPCaXcatWC27i2BbDHQeIyZ2Pasvq3+roP3hALaLDEzNsQ0CV/qolz
         ql/TvQnQPJvBJ2Al4JqZfDFIA8m29UWlklqJtOpWRswpv9d236QY5CEhl2BEi81B8PRT
         vqow==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=VPpHO8Za9vk3lF1XVMCTimcFu7ufr9wxWwzDUvtzIrs=;
        fh=cWTTDf2Uz/KtWHyOyq1svsS/6mjjsasp/5D4O+OZLIg=;
        b=oJM6Qw57Kh84edQ2uM+4oYG2cLMQmjSrACejj4Kz8hE+0/fqMlyaYICGq0IgxCRP5h
         4sQmzZQ4TxcR+fzF7r20uyoe5P/0iIJhLqxR4w47/ZO1eVGM+96I5urwcUP2MWUQCyQd
         VII8wqMyyA03KNzcX7Gx1Oz9JZpr18nifRiabgDZ4GWHw/2bb/A2eGIX9njGO7DwIsgZ
         FcSBMxRm80SYd3DjRPdltBemwqNSZvZtY38m8X5YZG2vz6XfDPI5F/TTN2DEYMefxDrQ
         gnlBm/iRSnTpJd1jjXT6SKN+XVHF96GFYTrsCZyNGqXQ03jjFzsTsk/paj9xE2c91Zg3
         Xuuw==;
        darn=alsa-project.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795805870; x=1796410670;
 darn=alsa-project.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=VPpHO8Za9vk3lF1XVMCTimcFu7ufr9wxWwzDUvtzIrs=;
        b=M4qr+PpaQca2vuwd7kFwjDug/BdMVIVGsS0ggVT94LcqQmeOjItOzdb6FEb1SSxMsa
         9HSpHawg4WjiLCRhj4wZyl/M53qDSyabli3Ze+puH/6XF3qFs6xw+IRkBcnJI2efJ11w
         XH+GGiLwsS+wVU3DhIKliQgbs5Ubzl/ThJc2lELDxy9JLY7sztX3mSLTaG5lgHRzLGFX
         5mf4j/9kPPrY8tu1SsggKwyYmsg0GUPXijjvlFMJnF7uPDPB4M34uIA033JWVVHfCwQE
         fpbNMOT2BpV5PCGus85fTwLXKAF4F50VusX2wzZS7FpRSOmOXQQEzZbihBlX8KSChW0m
         pT3Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795805870; x=1796410670;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=VPpHO8Za9vk3lF1XVMCTimcFu7ufr9wxWwzDUvtzIrs=;
        b=i5sCO6NwpJipXqRScMiZF41L/CJczML5mx5Mp4+xom8lqCgUZS1N5FkMDcahS4tYB6
         iWCUkisfqmL5Gik3zsC520qN5Wgprv8fwcELdUCvg7PUIxJRBBThY34UPkJZ53Oa9ZhF
         LpVpRbbrp7HqItg7DOplMfnjuwuUCBqAqb7QMk7aPVKKuJAoIolNwZWfDnKxoRhyPogl
         Hr9VQt6+EF7V/YVBDP09E+z4UhCfe3Gnu53lTFU7SgDi3/bNcifbu5Z4s4v2xOsOI2wx
         iigqT0UJMhaLAVUTF+X26ruYehJifUnzzEkCTf4IEqTGK3pbK4GH+PJfyZwrOcmJppwB
         RyEA==
X-Gm-Message-State: APuU4Z/Xaq/9wK9AdJytxM7fX/1kJXDRr0Y4FXJT6znz8Xn6qFc+Ie3J
	Y4gxg3ngxlrzzLHoMza3nm13XI2/vm0aYun5EakZALd2N5bMoXv0xaE5lxbvTM9q93ylakpHDeW
	q6Gh1PHhdvWY/pCukrUEdHe4BzWTCZlfJViK1K7w=
X-Gm-Gg: AZFdTZdX2hdcoK0QOSqfnGoB4OOhIoo0E5iOSBwWP8Bwfq1DCAin59jw/B2FoiGl2Je
	rWtQQtSa5d0vaA6/9w5/zv9N52teHwAH+X458LnQMU0EEq9sbmbc85I/cCpU/HlR/rLBeerwxuJ
	bkuVezehG5ymOWjhtBBhE3hhTsCEPoLn9sN0kKf4BvC/2hImrNS1nOFOH8HCKeeOAcMtx0ztF7J
	XeACnUnks6n44Fu4eSalhnIOT5+xl/Zqzlz8BK38OA+cuIrw/K3/iAId+MWMeVpdoBraA6zx1qx
	edhy+Z1fs109qeFNY2pnn1Ed4TuQ0i6tG5XCOG/KKh3HGYQiTPPjwymiPh/I30bBQo/GtfDeGOL
	vPRUWAt5SnjmLutX+1ZzvXNnTG/7OMW0pBV3JhS8=
X-Received: by 2002:a17:90b:1b0e:b0:3b5:3606:f7a with SMTP id
 98e67ed59e1d1-3b536060fa4mr3875956a91.1.1795805869744; Fri, 27 Nov 2026
 10:57:49 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: Hannah Mckeigue <hannahmorvenmckeigue@gmail.com>
Date: Fri, 27 Nov 2026 18:57:38 +0000
X-Gm-Features: Aa3M54pTnc4DzkGWmEB37AnO4MBJNprFVLf1H4IG1mLi1dQuT2qLAqC8YQeSJdE
Message-ID: 
 <CAKWHGTH_ZbXSX3nvj5cq+vmpWYGSzf+ogZ932w72U2Y9N9cGfg@mail.gmail.com>
Subject: 
 =?UTF-8?Q?=5BPATCH_REQUEST=5D_DMI_Quirk_Needed=3A_ASUS_UX3480KA_=28AMD?=
	=?UTF-8?Q?_ACP70=29_=E2=80=93_No_Internal_Speakers?=
To: alsa-devel@alsa-project.org
Cc: linux-sound@vger.kernel.org, Vijendar.Mukunda@amd.com, broonie@kernel.org,
	tiwai@suse.de, perex@perex.cz, vkoul@kernel.org,
	yung-chuan.liao@linux.intel.com
X-MailFrom: hannahmorvenmckeigue@gmail.com
X-Mailman-Rule-Hits: nonmember-moderation
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; header-match-alsa-devel.alsa-project.org-0;
 header-match-alsa-devel.alsa-project.org-1; emergency; member-moderation
Message-ID-Hash: VTTUV52TB37IV73U2X3HR2F7OQ77YSWL
X-Message-ID-Hash: VTTUV52TB37IV73U2X3HR2F7OQ77YSWL
X-Mailman-Approved-At: Wed, 02 Dec 2026 10:32:09 +0000
Content-Transfer-Encoding: base64
Content-Type: text/plain; charset="UTF-8"
X-Content-Filtered-By: Mailman/MimeDel 3.3.10
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: "Alsa-devel mailing list for ALSA developers -
 http://www.alsa-project.org" <alsa-devel.alsa-project.org>
Archived-At: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/VTTUV52TB37IV73U2X3HR2F7OQ77YSWL/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>

SGVsbG8sDQoNCkkgd291bGQgbGlrZSB0b0hlbGxvLA0KDQpJIHdvdWxkIGxpa2UgdG8gcmVxdWVz
dCBhIERNSSBxdWlyayBmb3IgdGhlIEFTVVMgWmVuYm9vayAxNCBVWDM0ODBLQSAoQU1EDQpBQ1A3
MCBwbGF0Zm9ybSkuIFRoZSBpbnRlcm5hbCBzcGVha2VycyBhcmUgbm9uLWZ1bmN0aW9uYWwsIHJl
c3VsdGluZyBpbg0KIkR1bW15IE91dHB1dCIuIFRoZSBIREEgcGF0aCAoNjM6MDAuMSkgd29ya3Mg
Zm9yIEhETUksIGJ1dCB0aGUgQUNQIHBhdGgNCig2MzowMC41KSBmYWlscyB0byBjcmVhdGUgYSBz
b3VuZCBjYXJkIGZvciB0aGUgaW50ZXJuYWwgc3BlYWtlcnMgYmVjYXVzZQ0KdGhlIGtlcm5lbCBk
b2VzIG5vdCBtYXRjaCB0aGlzIGxhcHRvcCBtb2RlbCB0byB0aGUgY29ycmVjdCBtYWNoaW5lIGRy
aXZlci4NCg0KVGhlIHNuZF9zb2NfdGFzMjc4M19zZHcgZHJpdmVyIGlzIGxvYWRlZCwgYW5kIHRo
ZSBmaXJtd2FyZSBmaWxlcyBhcmUNCnByZXNlbnQsIHNvIHRoZSBtaXNzaW5nIHBpZWNlIGlzIHRo
ZSBBQ1BJL0RNSSBtYXRjaCBlbnRyeSBmb3IgVVgzNDgwS0EgaW4NCnRoZSBBTUQgU291bmRXaXJl
IG1hY2hpbmUgZHJpdmVyIHRhYmxlLg0KDQpMYXVuY2hwYWQgYnVnOiBodHRwczovL2J1Z3MubGF1
bmNocGFkLm5ldC9idWdzLzIxNzI2NzINCg0KSSBhbSBoYXBweSB0byB0ZXN0IHBhdGNoZXMgYW5k
IHByb3ZpZGUgYW55IG5lY2Vzc2FyeSBsb2dzLiBBbnkgZ3VpZGFuY2UNCndvdWxkIGJlIGdyZWF0
bHkgYXBwcmVjaWF0ZWQuDQoNClRoYW5rIHlvdS4NCg0KQmVzdCByZWdhcmRzLA0KSGFubmFoDQo=
