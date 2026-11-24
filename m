Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33F37606A31A
	for <alsa-devel@archiver.kernel.org>; Wed,  2 Dec 2026 10:31:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=XLhVangG;
	dkim=permerror header.d=gmail.com header.i=@gmail.com header.a=rsa-sha1 header.s=20260707 header.b=RjfdbO+z
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id 9371360292;
	Wed,  2 Dec 2026 11:31:45 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz 9371360292
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1796207515;
	bh=v0dn/HKj+V0DqkozYMsO84PauLQ/TMg6ZHFj1F6GsQw=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc:List-Id:
	 List-Archive:List-Help:List-Owner:List-Post:List-Subscribe:
	 List-Unsubscribe:From;
	b=XLhVangGVdhELxQWGDoUlp11O05t5d+OmFdNvuUUWGEwp2l8AGIoPxP9Jql3dfKB9
	 ACZmzisaz85LhlL3y+IUcqhsO7u3EkJ0NhjVPu/elGsF3PIUqSn/CuB6Ahei4xPu9G
	 KJZWIkaE/ifHMOJJ5zDkjdn2K4KT0pR82QaNHpF0=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id A45D6F80642; Wed,  2 Dec 2026 11:30:54 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id 94D09F8064F;
	Wed,  2 Dec 2026 11:30:54 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 97F50F80580; Tue, 24 Nov 2026 19:44:37 +0100 (CET)
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Spam-Level: 
X-Spam-Status: No, score=-0.9 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
Authentication-Results: alsa1.perex.cz;
 arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.175
ARC-Seal: i=2; d=alsa-project.org; s=arc; a=rsa-sha256; cv=pass; t=1795545875;
	b=J2K2+Vple6Nbklb0BAkw5sKov89D4nIBgb9tlowEiR62rLaXIugomPrODPtHaXePg9qW
	 dUWnd0IIjLu7dFCMlqzxlvAatFooTbf/YYyZ1ZqAWAujPtYUKxUvFY3Pa4K4LbBMFJI2S
	 PQFq5BJZE0kS388VS7riDqOYGVi44KlU/IlLHkEcj6UnAjCR+iRIwxwAGA6AMMT4QEEk6
	 7w0758iXMiTnGgLnSYRACJ4BA8NkBEVnVOaXpcXIctNz8896TGB5tbefbuYxINqu3bFP6
	 OgHfEujCwuo7K43Z9w7X+9q97fp2fZHdaN218qFF3SDK+L18fwGfV6z83BNgP6U0V4w==
ARC-Message-Signature: i=2; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1795545875;
	h=DKIM-Signature:MIME-Version:From:Date:Message-ID:Subject:To;
	bh=TkB0UZEACjlUq6Z67gJhOqdw8xFkhbmpdpBpwHYhtPs=;
	b=D3ha5j1a917WDLxewf3lkwa8oCVvc5ew+kLSxKr3Tgh2a/QpVz7z+r3tOioInrDmdV6e
	 ndsE8/otpT/vVd9bH7zttSTKy8cXttPrco2lmRcQT9YJmhTf4G4vFMajptvAaNZOEbPVD
	 /6vdYsp6I6Mv43z8r5AUJArGsd6mF7EjzqzuBZ+zCzmyY7Hf5+oiQ5JuM3ZnCJaKKfCwZ
	 j5VYiFnvJpuogOkzXGzJAuDUEYDC57e90Q4YQ3aTNj6AK3Yw6YrXWBV0cE0PigsW4mmO+
	 VzirDnWXsyex15PT1Iad8amJEz5i2H6vwEtslFT8eonJEw1aU8jP5G3Zab4HPx4aUuA==
ARC-Authentication-Results: i=2; alsa1.perex.cz;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=RjfdbO+z;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.175
Received: from mail-oi1-f175.google.com (mail-oi1-f175.google.com
 [209.85.167.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest
 SHA256)
	(No client certificate requested)
	by alsa1.perex.cz (Postfix) with ESMTPS id 19246F80185
	for <alsa-devel@alsa-project.org>; Tue, 24 Nov 2026 19:44:33 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz 19246F80185
Authentication-Results: alsa1.perex.cz;
	dkim=pass (2048-bit key,
 unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=RjfdbO+z
Received: by mail-oi1-f175.google.com with SMTP id
 5614622812f47-5722bc8ddc5so1661447b6e.2
        for <alsa-devel@alsa-project.org>;
 Tue, 24 Nov 2026 10:44:33 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1795545872; cv=none;
        d=google.com; s=arc-20260327;
        b=DN2YsUnYzKMRw1MSiVkBAf0eLYMDCpZkQauLcglI0jz9v2lEDFFWkC1Im2EbCUAraD
         Fo6WMk5BWHfVTwOIRToWcEJnP2URYFmy/EPVXdgR75Kg1nJL6OrQ/NgeZdUCW6W9YmNm
         9CAedFPfpr5fxW6lDbV7A+3SccUSPyJ+SGK8+Oh0Gc/2k041FfyRqdassxR96StDLgZ8
         dZG/C3TiqeSHKioEy8n00qY20/0TMhzuH6aYB83/bKGC50qezRURjhAURxxcnesChx3G
         WJNxBeKm9OjIGexHOa4QH9w+QBxsf+/R7wUnx8aTdHTLTwX5f5vgXNHn2oVH7JM3Eoxw
         nKxg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=Mqto4bNGsj7tQeqwGDaiuVqomI9Ubwgd/F2xSAfEhDQ=;
        fh=BQRdV9AWD1b2udi+etg/5dxtCuejL6NkM40OS0Mb0JI=;
        b=RY4nhps9nHCiJsSPnkc2ShURSOBm9areWmrQEWoRmo5ADw7c+YDJBexXuwkGxH4lKu
         8+xCKlgvKNP7nfAMmRfrMHKrEmnbZ+7Mp1jRS1RfUaLgI7Ip09vynzUaRunuoSRddFpD
         j932FBc2URbzBwHLKDN93mwwfMfvHWf4DP/B7Ur9o3cIq7goj/YPa5+AnpPwTFvTAgAg
         fKzzoZUBcp94ifAtE8sSVwLkQaSu5GaQ8VgoMtXIMv/BxUs+v6WVnXM9geQ1NHl+NXCF
         whvhUvWK/E2m7dc8NNCReZ9wzVtQUrfDZfADLAwmnDeHve2NE+jd2GF/ialEMexgBzGG
         HIJA==;
        darn=alsa-project.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795545872; x=1796150672;
 darn=alsa-project.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Mqto4bNGsj7tQeqwGDaiuVqomI9Ubwgd/F2xSAfEhDQ=;
        b=RjfdbO+zy9B+3BzSYKIgYBzaVHU4deUapn2B7Kf9gqWvWTScTqzPwn0OtWhOyjzK5m
         l5teEa/GxNglq2XMBgg9kuctorUS1p50GYzKbGeA/GTOLLK56ihkSxo9xa8yOY7sI4BT
         FIXXz2ABRwfmByqn7uQ49Ai0Yw7U+Yoc8vPORvBcM71P+A+WQFvFiuK4h0NfsxlOU/Bw
         0HolaJsOvWZ7P/7EA30I5nAjKnECyan8bdXLhKAjjjquPqSkGY+RiR681ILCm3f3/ktD
         rfKoAdvW0PV5Dhl5X6yvubVg037irLmfcqfPPZ+z0c+tvxRxLP6kt9YWsvW/Fim1ENA+
         kwpA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795545872; x=1796150672;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Mqto4bNGsj7tQeqwGDaiuVqomI9Ubwgd/F2xSAfEhDQ=;
        b=XpHdurHomcsCs5jqJx3TtGgClVqdxPJAts66Nxqvtr7U6QVzYrLtjJrpYrMSlVOI9Z
         OG32Eee0Ist/YDtbKJQt7YiVaIZ7JczFxvjPXBSEXHhiUEnSUnCE4mXJvQvF+1duGEjL
         66iaLgyWhPpyLGPERMSDQcyhDf0xjE+jt1qxy3yAHDCOA5paY8YsXHD4QSId9TFVqYPG
         yLRXBMj/tDbiH65PM3A5aVPdXtbVSzBG1bnIq/KS26mVAKjuCyavA/iIg47rhmvGTX6Z
         swvFfnBeGgFFpmrIMBysKzKVPkE606GiUGMzC8AihgOpNOMOo6938rTRTKcHu+3fRx60
         BkYg==
X-Gm-Message-State: APuU4Z91tqwZ2lmAvXoIEpPDs196c4KaEJMiDfpLGvqAFD4hatLAxT9f
	LNEgo5kkbIkTu3rPGhPMwde5+7Cc/wv9qkJX6qEs6MoZxp4uj6mc1bqtgRKs20YiNw64SlkcVfh
	X1b+1nfTFl5dyw6kTlNVRWjct66bf/Ss=
X-Gm-Gg: AZFdTZd/+ejwpGB9aKam2gFEv+3NmeUoM10TY6lcKCGGgXxKggVNk2aBZCiM8I53bqM
	u6OIH2iSq1/qAF/dLd0a0D1PtOcagUj+diFIx8V1C7XenTskyHZAL8QF6zLnS+MlDUFohB8hLGk
	sHgQZgSI6VIZMczz2zywvzNVVTZ6cjAPx50z/+sH+7SxVS1ZeRwFF46OV/uyCd5JmQwoJurPm0e
	m8cPQuSLhF3jPXNQwjW8XQbQelret3dK8y/kKt6N2m8iFJoM7dHlWKIQ4VZW7u4OsTVsrlLrGUK
	5DxTaDO3kzKnqOLiYWqP3cc2KhqDhdev+a5pLWyH2hgBzN/7A1ioPRhS1Apd8WHqapSHrBWd+GT
	B/Y9rmlh8hzzFn/QHSKCD0bofyDzwGWV6tShWPiOZCuXpj3lDRViMEnOSQ0Ei7E7QMs256Q==
X-Received: by 2002:a05:6808:c2bd:b0:4f6:6041:f0a2 with SMTP id
 5614622812f47-57a0b34c30amr14740555b6e.27.1795545871520; Tue, 24 Nov 2026
 10:44:31 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: 
 <CAKxS5A_OhoDGvVXZUnvUtv=j0zQ5Txq8g9_ScCPw12ZKfrmxOw@mail.gmail.com>
 <2dd667af-308a-4b72-af97-707b0a493f3e@amd.com>
 <CAKxS5A_pTv7qky_+izy+wxqq7gN0XBjoqUTo9OhNCuo_BLZ4bA@mail.gmail.com>
 <b8f9c082-5536-495c-a449-039187f979ad@amd.com>
In-Reply-To: <b8f9c082-5536-495c-a449-039187f979ad@amd.com>
From: =?UTF-8?Q?Alen_Ti=C5=A1ljar?= <alen.tisljar@gmail.com>
Date: Tue, 24 Nov 2026 19:43:53 +0100
X-Gm-Features: Aa3M54oW4s2b0BLq7ABqWtDVXhznH03BrUHsayTl5jhijjhhghpg6n8c6B6fxIg
Message-ID: 
 <CAKxS5A8LvJP6WpP8pO0ZmvA23BApaXbvm85F7yBUcoiamM3Nqw@mail.gmail.com>
Subject: Re: [BUG] ASoC: amd: yc: HP Notebook 255R G10 (board 8D22) missing
 from quirk table
To: Mario Limonciello <mario.limonciello@amd.com>
Cc: alsa-devel@alsa-project.org, broonie@kernel.org, Vijendar.Mukunda@amd.com
X-MailFrom: alen.tisljar@gmail.com
X-Mailman-Rule-Hits: nonmember-moderation
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; header-match-alsa-devel.alsa-project.org-0;
 header-match-alsa-devel.alsa-project.org-1; emergency; member-moderation
Message-ID-Hash: YJEBJGRH4IPX36R3T2CZO6YOCNIG6C4A
X-Message-ID-Hash: YJEBJGRH4IPX36R3T2CZO6YOCNIG6C4A
X-Mailman-Approved-At: Wed, 02 Dec 2026 10:30:40 +0000
Content-Transfer-Encoding: base64
Content-Type: text/plain; charset="UTF-8"
X-Content-Filtered-By: Mailman/MimeDel 3.3.10
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: "Alsa-devel mailing list for ALSA developers -
 http://www.alsa-project.org" <alsa-devel.alsa-project.org>
Archived-At: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/YJEBJGRH4IPX36R3T2CZO6YOCNIG6C4A/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>

SGkgTWFyaW8sDQoNClNvcnJ5IGZvciB0aGUgdmVyeSBsYXRlIHJlcGx5LiBZb3VyIGVtYWlsIHdh
cyBtb250aHMgYWdvLCBidXQgSSBoYWQgc29tZQ0KcGVyc29uYWwgbWF0dGVycyB0byB0YWtlIGNh
cmUgb2YgYW5kIG9ubHkgZ290IGJhY2sgdG8gdGhpcyBub3cuDQoNClRoYW5rcyBmb3IgdGhlIHBv
aW50ZXJzLiBJIGZvbGxvd2VkIHRoZW06IEkgYnVpbHQgbWFpbmxpbmUgdjcuNC1yYzQgd2l0aCBt
eQ0KcGF0Y2ggYXBwbGllZCBhbmQgdGVzdGVkIGl0IG9uIG15IEhQIDI1NVIgRzEwIChib2FyZCA4
RDIyLCBSeXplbiA3IDc3MzVVKS4NCldpdGggdGhlIHF1aXJrLCB0aGUgYWNwNnggbWFjaGluZSBk
cml2ZXIgZW5hYmxlcyB0aGUgRE1JQyBhbmQgdGhlIGludGVybmFsDQptaWNyb3Bob25lIHdvcmtz
IGFzIGV4cGVjdGVkLg0KDQpJJ3ZlIHNlbnQgdGhlIHBhdGNoIHRvIGxpbnV4LXNvdW5kIHdpdGgg
eW91IG9uIENjOg0KaHR0cHM6Ly9sb3JlLmtlcm5lbC5vcmcvci8yMDI2MTEyNDE4MjMyOS4yMDQy
OC0xLWFsZW4udGlzbGphckBnbWFpbC5jb20NCg0KSWYgeW91IGhhdmUgdGltZSB0byB0YWtlIGEg
bG9vaywgSSdkIGFwcHJlY2lhdGUgYW55IGZlZWRiYWNrLg0KDQpUaGFua3MgYWdhaW4sDQpBbGVu
DQoNCk9uIFdlZCwgMTMgTWF5IDIwMjYgYXQgMjM6NDQsIE1hcmlvIExpbW9uY2llbGxvIDxtYXJp
by5saW1vbmNpZWxsb0BhbWQuY29tPg0Kd3JvdGU6DQoNCj4gSGkgQWxlbiwNCj4NCj4gWW91IGNh
biBjaGVjayBvdXQgdGhlIG1haW5saW5lIGtlcm5lbCB0cmVlIGFuZCBhcHBseSB5b3VyIHBhdGNo
IHRvIHRoYXQNCj4gYW5kIGJ1aWxkIGl0LiAgVGhpcyBpcyB0aGUgdXBzdHJlYW0gYnVpbGQgaW5z
dHJ1Y3Rpb25zLiAgVGhleSdyZSBwcmV0dHkNCj4gdmVyYm9zZSB0aG91Z2ggZm9yIHNvbWVvbmUg
bm90IGZhbWlsaWFyLg0KPiBodHRwczovL2RvY3Mua2VybmVsLm9yZy9rYnVpbGQvaW5kZXguaHRt
bA0KPg0KPiBIZXJlIGFyZSBzb21lIGluc3RydWN0aW9ucyBmb3IgRmVkb3JhOg0KPiBodHRwczov
L2RvY3MuZmVkb3JhcHJvamVjdC5vcmcvZW4tVVMvcXVpY2stZG9jcy9rZXJuZWwtYnVpbGQtY3Vz
dG9tLw0KPiBIZXJlIGFyZSBzb21lIGZvciBBcmNoOg0KPiBodHRwczovL3dpa2kuYXJjaGxpbnV4
Lm9yZy90aXRsZS9LZXJuZWwvQXJjaF9CdWlsZF9TeXN0ZW0NCj4NCj4gR2VuZXJhbGx5IHNwZWFr
aW5nIEkgc3VnZ2VzdCB3b3JraW5nIHdpdGggYW4gTExNIHRvIGhlbHAgeW91IHdpdGgNCj4gbG9j
YWxpemVkIGluc3RydWN0aW9ucyBmb3IgeW91ciBkaXN0cmlidXRpb24gaWYgbm9uZSBvZiB0aG9z
ZSBsaW5rcyBoZWxwLg0KPg0KPiBXaGVuIHlvdSdyZSByZWFkeSB0byBzdWJtaXQgeW91ciBwYXRj
aCB5b3UgY2FuIGZpbmQgdGhlIGRldGFpbHMgaGVyZToNCj4gaHR0cHM6Ly9kb2NzLmtlcm5lbC5v
cmcvcHJvY2Vzcy9zdWJtaXR0aW5nLXBhdGNoZXMuaHRtbA0KPg0KPiBUaGFua3MsDQo+DQo+IE9u
IDUvMTIvMjYgMDA6NDksIEFsZW4gVGnFoWxqYXIgd3JvdGU6DQo+ID4gSGkgTWFyaW8sDQo+ID4N
Cj4gPiB0aGFua3MgZm9yIHRoZSBxdWljayByZXNwb25zZS4gSSdtIG5vdCBzZXQgdXAgdG8gYnVp
bGQgYSBjdXN0b20ga2VybmVsDQo+ID4gbG9jYWxseSB5ZXQuDQo+ID4NCj4gPiBXb3VsZCBpdCBi
ZSBwb3NzaWJsZSBmb3IgeW91IHRvIHBvaW50IG1lIGF0IGEgdGVzdCBrZXJuZWwgYnVpbGQgKGUu
Zy4gYQ0KPiA+IERLTVMgbW9kdWxlLCBvciBhIGtlcm5lbCBidWlsZCBmcm9tIHlvdXIgdHJlZSkg
dGhhdCBJIGNvdWxkIGluc3RhbGwgYW5kDQo+ID4gdGVzdD8NCj4gPg0KPiA+IEFsdGVybmF0aXZl
bHksIEknbSB3aWxsaW5nIHRvIGZvbGxvdyBidWlsZCBpbnN0cnVjdGlvbnMgaWYgeW91IGhhdmUg
YQ0KPiA+IHJlY29tbWVuZGVkIHdvcmtmbG93Lg0KPiA+DQo+ID4gUmVnYXJkcywNCj4gPiBBbGVu
DQo+ID4NCj4gPiBPbiBNb24sIE1heSAxMSwgMjAyNiwgMjM6MjkgTWFyaW8gTGltb25jaWVsbG8g
PG1hcmlvLmxpbW9uY2llbGxvQGFtZC5jb20NCj4gPiA8bWFpbHRvOm1hcmlvLmxpbW9uY2llbGxv
QGFtZC5jb20+PiB3cm90ZToNCj4gPg0KPiA+DQo+ID4NCj4gPiAgICAgT24gNS8xMS8yNiAxNTo0
OSwgQWxlbiBUacWhbGphciB3cm90ZToNCj4gPiAgICAgID4gSGVsbG8sDQo+ID4gICAgICA+DQo+
ID4gICAgICA+IFRoZSBpbnRlcm5hbCBtaWNyb3Bob25lIG9uIHRoZSBIUCBOb3RlYm9vayAyNTVS
IEcxMCBkb2VzIG5vdCB3b3JrDQo+IG9uDQo+ID4gICAgICA+IExpbnV4IGJlY2F1c2UgdGhlIGJv
YXJkIGlzIG1pc3NpbmcgZnJvbSB0aGUgQUNQNnggRE1JIHF1aXJrIHRhYmxlDQo+IGluDQo+ID4g
ICAgICA+IHNvdW5kL3NvYy9hbWQveWMvYWNwNngtbWFjaC5jLg0KPiA+ICAgICAgPg0KPiA+ICAg
ICAgPiBIYXJkd2FyZToNCj4gPiAgICAgID4NCj4gPiAgICAgID4gTGFwdG9wOiBIUCBOb3RlYm9v
ayAyNTVSIEcxMA0KPiA+ICAgICAgPiBCb2FyZCBuYW1lOiA4RDIyIChIUCkNCj4gPiAgICAgID4g
QXVkaW8gY29wcm9jZXNzb3I6IEFNRCBBQ1AvQUNQM1gvQUNQNngNCj4gPiAgICAgID4gQW5hbG9n
IGNvZGVjOiBSZWFsdGVrIEFMQzIzNiAod29ya2luZyBmaW5lIGZvcg0KPiBzcGVha2Vycy9oZWFk
cGhvbmVzKQ0KPiA+ICAgICAgPg0KPiA+ICAgICAgPiBTeW1wdG9tczoNCj4gPiAgICAgID4NCj4g
PiAgICAgID4gSW50ZXJuYWwgbWljcm9waG9uZSBpcyBub3QgY2FwdHVyZWQuDQo+ID4gICAgICA+
IE5vIGFjcDZ4IERNSUMgZGV2aWNlIGFwcGVhcnMgaW4gYXJlY29yZCAtbCDigJQgb25seSB0aGUg
QUxDMjM2DQo+IGFuYWxvZw0KPiA+ICAgICAgPiBpbnB1dHMgYXJlIGxpc3RlZC4NCj4gPiAgICAg
ID4gSW4gZG1lc2csIHRoZSBBQ1A2eCBQQ0kgZGV2aWNlIGlzIGVuYWJsZWQuDQo+ID4gICAgICA+
DQo+ID4gICAgICA+IFRlc3RlZCBvbjoNCj4gPiAgICAgID4NCj4gPiAgICAgID4gVWJ1bnR1IDI0
LjA0IExUUyAoYm9hcmQgOEQyMiBpcyBub3QgcHJlc2VudCBpbiB0aGUgbWFpbmxpbmUNCj4gPiAg
ICAgID4gYWNwNngtbWFjaC5jIGFzIG9mIHRvZGF5KQ0KPiA+ICAgICAgPg0KPiA+ICAgICAgPiBS
ZWxldmFudCBkbWVzZyBvdXRwdXQ6DQo+ID4gICAgICA+DQo+ID4gICAgICA+ICAgICAgc25kX3Bj
aV9hY3A2eCAwMDAwOjAzOjAwLjU6IGVuYWJsaW5nIGRldmljZSAoMDAwMCAtPiAwMDAyKQ0KPiA+
ICAgICAgPg0KPiA+ICAgICAgPiBubyBmdXJ0aGVyIEFDUDZ4L0RNSUMgbWVzc2FnZXMgZm9sbG93
DQo+ID4gICAgICA+DQo+ID4gICAgICA+IGFyZWNvcmQgLWw6DQo+ID4gICAgICA+DQo+ID4gICAg
ICA+ICoqKiogTGlzdCBvZiBDQVBUVVJFIEhhcmR3YXJlIERldmljZXMgKioqKg0KPiA+ICAgICAg
PiBjYXJkIDE6IEdlbmVyaWNfMSBbSEQtQXVkaW8gR2VuZXJpY10sIGRldmljZSAwOiBBTEMyMzYg
QW5hbG9nDQo+ID4gICAgIFtBTEMyMzYgQW5hbG9nXQ0KPiA+ICAgICAgPiBjYXJkIDE6IEdlbmVy
aWNfMSBbSEQtQXVkaW8gR2VuZXJpY10sIGRldmljZSAyOiBBTEMyMzYgQWx0IEFuYWxvZw0KPiA+
ICAgICAgPiBbQUxDMjM2IEFsdCBBbmFsb2ddDQo+ID4gICAgICA+DQo+ID4gICAgICA+IFN1Z2dl
c3RlZCBmaXg6DQo+ID4gICAgICA+DQo+ID4gICAgICA+IEFkZCB0aGUgZm9sbG93aW5nIGVudHJ5
IHRvIHljX2FjcF9xdWlya190YWJsZVtdIGluDQo+ID4gICAgICA+IHNvdW5kL3NvYy9hbWQveWMv
YWNwNngtbWFjaC5jLCBhbmFsb2dvdXMgdG8gY29tbWl0IDBjNjQ5OGE1OWZiYg0KPiA+ICAgICAg
PiAoIkFTb0M6IGFtZDogeWM6IEFkZCBIUCAyNTUgRzEwIGludG8gcXVpcmsgdGFibGUiKSB3aGlj
aCBoYW5kbGVkDQo+IHRoZQ0KPiA+ICAgICAgPiBjbG9zZWx5IHJlbGF0ZWQgSFAgMjU1IEcxMCAo
Ym9hcmQgOEIyRik6DQo+ID4gICAgICA+DQo+ID4gICAgICA+IHsNCj4gPiAgICAgID4gICAgICAu
ZHJpdmVyX2RhdGEgPSAmYWNwNnhfY2FyZCwNCj4gPiAgICAgID4gICAgICAubWF0Y2hlcyA9IHsN
Cj4gPiAgICAgID4gICAgICAgICAgRE1JX01BVENIKERNSV9CT0FSRF9WRU5ET1IsICJIUCIpLA0K
PiA+ICAgICAgPiAgICAgICAgICBETUlfTUFUQ0goRE1JX0JPQVJEX05BTUUsICI4RDIyIiksDQo+
ID4gICAgICA+ICAgICAgfQ0KPiA+ICAgICAgPiB9LA0KPiA+ICAgICAgPg0KPiA+ICAgICAgPiBJ
J20gaGFwcHkgdG8gdGVzdCBhbnkgcHJvcG9zZWQgcGF0Y2ggb24gdGhpcyBoYXJkd2FyZS4gSSdt
IG5vdA0KPiA+ICAgICAgPiBjdXJyZW50bHkgc2V0IHVwIHRvIHN1Ym1pdCBhIGZvcm1hbCBwYXRj
aCB2aWEgZ2l0IHNlbmQtZW1haWwsIGJ1dA0KPiBpZg0KPiA+ICAgICAgPiBubyBvbmUgaXMgYWJs
ZSB0byBwaWNrIHRoaXMgdXAsIEknbSB3aWxsaW5nIHRvIHN1Ym1pdCBvbmUgbXlzZWxmLg0KPiA+
ICAgICAgPg0KPiA+ICAgICAgPiBUaGFuayB5b3UsDQo+ID4gICAgICA+DQo+ID4gICAgICA+IEFs
ZW4gVGnFoWxqYXINCj4gPg0KPiA+ICAgICBDYW4geW91IHRlc3QgdGhlIHBhdGNoIHRoYXQgeW91
IHByb3Bvc2VkIGFib3ZlIGFuZCBzZWUgaWYgaXQNCj4gPiAgICAgYWN0dWFsbHkgd29ya3M/DQo+
ID4NCj4NCj4NCg==
