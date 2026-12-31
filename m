Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F19F606A31F
	for <alsa-devel@archiver.kernel.org>; Thu, 31 Dec 2026 06:44:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=Lx6HWuur;
	dkim=pass (2048-bit key) header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=vqWi8afP
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id D54D260209;
	Thu, 31 Dec 2026 07:44:41 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz D54D260209
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1798699486;
	bh=krvzbwMh/vffi7Zj19QB4aBzUGB5R6eatRCUR5wdNxo=;
	h=From:To:CC:Subject:Date:List-Id:List-Archive:List-Help:List-Owner:
	 List-Post:List-Subscribe:List-Unsubscribe:From;
	b=Lx6HWuurZGtisy4GHs/9WmWtc2HOgTwUQ2OR7MsudGpYjJpj2wwzw4B11TbQQsf43
	 MzgtyrIlZMBiO+aOGmpiE0gPXXb2P6/EDZ64v3iSLhbLDll2hBBAw2bQ8kT8sxE5JI
	 ESnxLgsvskYRfG4D3iFDTDgrEVqac16WpzSMc4kw=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 0924DF805FE; Thu, 31 Dec 2026 07:44:16 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id C5EADF80608;
	Thu, 31 Dec 2026 07:44:16 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 00C15F8053D; Thu, 31 Dec 2026 07:44:11 +0100 (CET)
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Spam-Level: 
X-Spam-Status: No, score=-6.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
Authentication-Results: alsa1.perex.cz; arc=none smtp.remote-ip=211.75.126.72
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1798699450;
	b=J+G3YJFNdtLIx3Rxid8tyBgOSZxrzx+BZaDfvuoXRlumc/ewqHKPbQkgcAbyqavc9Y4A
	 MoLZNT3n6B+ygmxrFFnkR5DEn7fIticS8KE7/z1DAP4gR6SDmLpwruZFXDNX631ACK4g5
	 HyS+U8uxGIqw634GoYPKkvP8G/Dzv3u8a9EQRhKuDS4vYn7fp23hwTZ7fiU764VDCsmFk
	 hYLGyAfa0LSlEQ6zN4T5nob1r2kvc+fqrPZD/l3TR4KL4UOJ4lXkw/nD0yMCwVzPZDx6d
	 9fI7Sh3UNEN+89Vl1EktyIDogvilxRc1EqOCfRSKmFEc3A3K6HWWrR11SqGQwrYyy2A==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1798699450;
	h=DKIM-Signature:From:To:Subject:Date:Message-ID:MIME-Version;
	bh=krvzbwMh/vffi7Zj19QB4aBzUGB5R6eatRCUR5wdNxo=;
	b=Fa6zqGVZtgMr1NCUA4L3/7qJsLUFVEgY3JDK8/oMm6k9eU50FR4Fg7qxSmEVFGhMhpcT
	 Zxb67GI7j3HZnY+c0rLsFYgxPydqM+JEvZB4wfAUD40+AgOxSGT6vd+MDcDP3VlOIR0uu
	 XL2BKMU1tXDhSkPKv3QEcVKBGfiOe+MocJEuvb8xCBoyf5D6kOAiK5o7NhqYy7f3bjLKr
	 slsUDNKr2z5xu1MzMcYYArOxuG1Qfxo3Yg5v2ehIrS5XgxF+DUahPeJUZnMxjdRPiYFRq
	 7fWjv08nuPBvyUg7xUjU/3haX0YjljqUmZOvRopzjv89LzsAQ0MLrNlQRFoGU6V6FTQ==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	dkim=pass header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256
 header.s=dkim header.b=vqWi8afP;
	arc=none smtp.remote-ip=211.75.126.72
Received: from rtits2.realtek.com.tw (rtits2.realtek.com [211.75.126.72])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest
 SHA256)
	(No client certificate requested)
	by alsa1.perex.cz (Postfix) with ESMTPS id 187B8F8049C
	for <alsa-devel@alsa-project.org>; Thu, 31 Dec 2026 07:44:07 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz 187B8F8049C
Authentication-Results: alsa1.perex.cz;
	dkim=pass (2048-bit key,
 unprotected) header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256
 header.s=dkim header.b=vqWi8afP
X-SpamFilter-By: ArmorX SpamTrap 5.80 with qID 6BV6hxNgB607216,
 This message is accepted by code: ctloc85258
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=realtek.com; s=dkim;
	t=1798699439; bh=QoNnG4DWR6S6MOWSx5wV+oigU25OOA9iSSwXByKablU=;
	h=From:To:CC:Subject:Date:Message-ID:Content-Type:MIME-Version;
	b=vqWi8afPxI1Klxhl7niKzw2c6s8TH3IcpMkcmRRQDoOe3l9uj8q+RTq5UN6LLMYxh
	 YR6BZjbo+SbZzyRGXD+4GLXlqfRCQVqEBMGwC8SqRysJa5ONIFxtRaxjC+U3UCcWyW
	 Rc6/Ay2wA0FZMCc6x68n2AaBd2VKfKrGHi7+G14mSTFCCjxBst4Cmi7CYjouf9z6hN
	 o7ZywkXqMZdTYzGwJ1Gni3blaKzDErku4qoL0GRFRfwwq6mFLto6AUXdCZGM8WWvH1
	 F7nMMZ/RMeggMr2HbANjVCSY5F7ZJ3LjG0xMlAHZBr5I+BRSf7O1w7UGBhzKGKHDqX
	 l8y/ESdbi0YHw==
Received: from mail.realtek.com (rtkexhmbs02.realtek.com.tw[172.21.6.41])
	by rtits2.realtek.com.tw (8.15.2/3.29/5.94) with ESMTPS id 6BV6hxNgB607216
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Thu, 31 Dec 2026 14:43:59 +0800
Received: from RTKEXHMBS06.realtek.com.tw (10.21.1.56) by
 RTKEXHMBS02.realtek.com.tw (172.21.6.41) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Thu, 31 Dec 2026 14:44:00 +0800
Received: from RTKEXHMBS06.realtek.com.tw ([fe80::e1b8:2185:22f1:b5e3]) by
 RTKEXHMBS06.realtek.com.tw ([fe80::e1b8:2185:22f1:b5e3%10]) with mapi id
 15.02.2562.058; Thu, 31 Dec 2026 14:44:00 +0800
From: Kailang <kailang@realtek.com>
To: "Takashi Iwai (tiwai@suse.de)" <tiwai@suse.de>
CC: " (alsa-devel@alsa-project.org)" <alsa-devel@alsa-project.org>,
	"linux-sound@vger.kernel.org" <linux-sound@vger.kernel.org>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
Subject: Speaker no sound on  HP Pavilion platform
Thread-Topic: Speaker no sound on  HP Pavilion platform
Thread-Index: Ad2Y8fG6y4ooATeXQ5SygPoMrFowWQ==
Date: Thu, 31 Dec 2026 06:43:59 +0000
Message-ID: <1d649bdcca8a44d592668e49299e098b@realtek.com>
Accept-Language: zh-TW, en-US
Content-Language: zh-TW
X-MS-Has-Attach: yes
Content-Type: multipart/mixed;
	boundary="_002_1d649bdcca8a44d592668e49299e098brealtekcom_"
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-ID-Hash: RN6OP4QC3CL3JW22ABAUVVUZPZD7SO3V
X-Message-ID-Hash: RN6OP4QC3CL3JW22ABAUVVUZPZD7SO3V
X-MailFrom: kailang@realtek.com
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
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/RN6OP4QC3CL3JW22ABAUVVUZPZD7SO3V/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>

--_002_1d649bdcca8a44d592668e49299e098brealtekcom_
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable

Hi Takashi,

HP Pavilion x360 14m-dh1xxx (103c:866e) codec:ALC295
HP Pavilion Power 15-cb0xx (103c:836b) codec:ALC295

Both platforms have the same issue: there is no sound from the speaker afte=
r booting up.
Take this patch will solve the issue.

BR,
Kailang


--_002_1d649bdcca8a44d592668e49299e098brealtekcom_
Content-Type: application/octet-stream; name="0000-alc295-hp-spk.patch"
Content-Description: 0000-alc295-hp-spk.patch
Content-Disposition: attachment; filename="0000-alc295-hp-spk.patch";
	size=1145; creation-date="Thu, 31 Dec 2026 06:43:37 GMT";
	modification-date="Thu, 31 Dec 2026 06:37:01 GMT"
Content-Transfer-Encoding: base64

RnJvbSAwM2E4YjFmMWI0NmMzOTEwZTYzMmUxNmJlZTBlZWU3MDgxZTAxYmUwIE1vbiBTZXAgMTcg
MDA6MDA6MDAgMjAwMQpGcm9tOiBLYWlsYW5nIFlhbmcgPGthaWxhbmdAcmVhbHRlay5jb20+CkRh
dGU6IFRodSwgMzEgRGVjIDIwMjYgMTQ6MTQ6MTIgKzA4MDAKU3ViamVjdDogW1BBVENIXSAgQUxT
QTogaGRhL3JlYWx0ZWsgLSBTcGVha2VyIG5vIHNvdW5kIGZvciBIUCBQYXZpbGlvbiBwbGF0Zm9y
bQoKSFAgUGF2aWxpb24geDM2MCAxNG0tZGgxeHh4ICgxMDNjOjg2NmUpIGNvZGVjOkFMQzI5NQpI
UCBQYXZpbGlvbiBQb3dlciAxNS1jYjB4eCAoMTAzYzo4MzZiKSBjb2RlYzpBTEMyOTUKQm90aCBw
bGF0Zm9ybXMgaGF2ZSB0aGUgc2FtZSBpc3N1ZTogdGhlcmUgaXMgbm8gc291bmQgZnJvbSB0aGUg
c3BlYWtlciBhZnRlciBib290aW5nIHVwLgpUYWtlIHRoaXMgcGF0Y2ggd2lsbCBzb2x2ZSB0aGUg
aXNzdWUuCgpUZXN0ZWQtYnk6IERhdmlkIERpYXogRmVybmFuZGV6IDxkYXZpZGlhemZ6QGdtYWls
LmNvbT4KCQlJYnJhaGltIFZhdGFuc2V2ZXIgPGlicmFoaW12YXRhbnNldmVyQGdtYWlsLmNvbT4K
U2lnbmVkLW9mZi1ieTogS2FpbGFuZyBZYW5nIDxrYWlsYW5nQHJlYWx0ZWsuY29tPgoKZGlmZiAt
LWdpdCBhL3NvdW5kL2hkYS9jb2RlY3MvcmVhbHRlay9hbGMyNjkuYyBiL3NvdW5kL2hkYS9jb2Rl
Y3MvcmVhbHRlay9hbGMyNjkuYwppbmRleCA0YzBkYTk4Y2ZlNDIuLmM3YTkzNzk5ZGM1OCAxMDA2
NDQKLS0tIGEvc291bmQvaGRhL2NvZGVjcy9yZWFsdGVrL2FsYzI2OS5jCisrKyBiL3NvdW5kL2hk
YS9jb2RlY3MvcmVhbHRlay9hbGMyNjkuYwpAQCAtNjU4LDYgKzY1OCw3IEBAIHN0YXRpYyB2b2lk
IGFsYzIyNV9pbml0KHN0cnVjdCBoZGFfY29kZWMgKmNvZGVjKQogCQlhbGNfdXBkYXRlX2NvZWZf
aWR4KGNvZGVjLCAweDRhLCAzIDw8IDEwLCAwKTsKIAkJYWxjX3VwZGF0ZV9jb2VmZXhfaWR4KGNv
ZGVjLCAweDU3LCAweDA0LCAweDAwMDcsIDB4NCk7IC8qIEhpZ2h0IHBvd2VyICovCiAJfQorCWFs
Y191cGRhdGVfY29lZl9pZHgoY29kZWMsIDB4MGQsIDM8PDIsIDApOyAvKiBzcGVha2VyIHVubXV0
ZSAqLwogfQogCiBzdGF0aWMgdm9pZCBhbGMyMjVfc2h1dHVwKHN0cnVjdCBoZGFfY29kZWMgKmNv
ZGVjKQo=

--_002_1d649bdcca8a44d592668e49299e098brealtekcom_--
