Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 281D0606A31A
	for <alsa-devel@archiver.kernel.org>; Thu, 24 Dec 2026 06:39:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=VMF+kajZ;
	dkim=pass (2048-bit key) header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=VukxXlQd
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id C52ED6018A;
	Thu, 24 Dec 2026 07:38:56 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz C52ED6018A
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1798094346;
	bh=XbCcaueGRQUeVZYh4zf5dq2xFdWrtf1YzOpUosh+mlk=;
	h=From:To:CC:Subject:Date:References:In-Reply-To:List-Id:
	 List-Archive:List-Help:List-Owner:List-Post:List-Subscribe:
	 List-Unsubscribe:From;
	b=VMF+kajZ2hSBZ8L9Zl30cUqy1VEAeHYhkER5AT7h4orn7rsm+WPOizWjtOCM1jDp6
	 CN1ZQZaCb/wP73e4JMQH0BMAa7IHqAvyJEeWMS7D8/JGBBnO3sWjcWCOH2xWNhNZgw
	 Omjm8sSsNwZtGB2t2Du+W2jafMkmfnOMhVceljLg=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 1F5AFF805FC; Thu, 24 Dec 2026 07:38:32 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id AECF1F805FA;
	Thu, 24 Dec 2026 07:38:32 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id A2E73F8055B; Thu, 24 Dec 2026 07:38:26 +0100 (CET)
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Spam-Level: 
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
Authentication-Results: alsa1.perex.cz; arc=none smtp.remote-ip=211.75.126.72
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1798094302;
	b=fk5jE0InTy9ApcyTxonLCqYg3qzeDIv327BBwXpOcgs2u6fCbxOBXjEUyzakQIH5sAqW
	 CfsWU6VgC99+pIkAxp/dTsZpRBUP5fXTvO9ZZV3KZJRtvHXzB9fEeYecXKO4qLVPUpwfe
	 160kZ06iF7PT+IjFvZtO4RuxtZS/+Yh9rHgq5idemfbJY3vbPnMKZnPWeJMfSSeb47JOm
	 P5IA7xGUKiBXjOELiS7mhIajsCDcSlx7JBRJ6UHzUup5XGo0EiRkhpUbMyk5ktfxVE6Ot
	 qNIZ5Rpt4r3L+J9nVtkJHaGWJemLxqJnM0v0HQhZPhozEM+uBt8m3K9gGXrfYGOSvxw==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1798094302;
	h=DKIM-Signature:From:To:Subject:Date:Message-ID:MIME-Version;
	bh=XbCcaueGRQUeVZYh4zf5dq2xFdWrtf1YzOpUosh+mlk=;
	b=MSrrrhBwf2JFZxt8U5zPaz8uYeGBl95cf/bZTkOMBPxB22AIKgZM0AtRcJkUG/PdTbKd
	 vTKsT2ji/14eloeITRx0zJrs4qxAbLDIR+R893fMmc5vQSa6bUYDWGp6lbbRxCMEUzMaK
	 eAPZJ2uVdT/bRWK2/YpkRN4pezDC79Jrnme+Vb730WD5bS9h75R572/pa+zC0lNPwAgEa
	 VrgfANrOx1C3nMQPZbfFg4LLiwnmurFLyruGgD0tLbizJNX3m/CbXZ/hDkL72PxkeyHNV
	 pAoPJU3FlgzheK522Xyt+1Y5dEnETPskO2rC7UhnhC6LciI5786UvAPtYMXaacNhI+w==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	dkim=pass header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256
 header.s=dkim header.b=VukxXlQd;
	arc=none smtp.remote-ip=211.75.126.72
Received: from rtits2.realtek.com.tw (rtits2.realtek.com [211.75.126.72])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest
 SHA256)
	(No client certificate requested)
	by alsa1.perex.cz (Postfix) with ESMTPS id AAA27F80088
	for <alsa-devel@alsa-project.org>; Thu, 24 Dec 2026 07:38:18 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz AAA27F80088
Authentication-Results: alsa1.perex.cz;
	dkim=pass (2048-bit key,
 unprotected) header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256
 header.s=dkim header.b=VukxXlQd
X-SpamFilter-By: ArmorX SpamTrap 5.80 with qID 6BO6cBb053184757,
 This message is accepted by code: ctloc85258
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=realtek.com; s=dkim;
	t=1798094291; bh=XbCcaueGRQUeVZYh4zf5dq2xFdWrtf1YzOpUosh+mlk=;
	h=From:To:CC:Subject:Date:Message-ID:References:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	b=VukxXlQdt96lLJqGHZraUgB8OWBh/xFfTS7yvdNrFPZraH5SZAfig77UxEzqNZLxD
	 DsqLjJBvbVfLFinyMgS2R2yknpfJm9cLIOrUHgOlBZpH1lZ81AOtNJBUYFnOr2Qxzf
	 KudX85aeua6ywP5r/zqwZFcUUYOfLlJhGpxdtRbqKOFzuvQxhuGGkOHSayZNbus9G7
	 7l7mg1MzEwacBygqM+kQ3VgixOZGLBndFQxkERblmH+aipO3dQ3udS8/ATVChlCe6t
	 A61P0xt3SDXL3XxqiA0wfYx33FHiVlDfX0y1ys0p2uKyzq4iTm2mmgnWVHpYCObVAj
	 d9lVU+O2XNXyg==
Received: from mail.realtek.com (rtkexhmbs02.realtek.com.tw[172.21.6.41])
	by rtits2.realtek.com.tw (8.15.2/3.29/5.94) with ESMTPS id 6BO6cBb053184757
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Thu, 24 Dec 2026 14:38:11 +0800
Received: from RTKEXHMBS06.realtek.com.tw (10.21.1.56) by
 RTKEXHMBS02.realtek.com.tw (172.21.6.41) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Thu, 24 Dec 2026 14:38:11 +0800
Received: from RTKEXHMBS04.realtek.com.tw (10.21.1.54) by
 RTKEXHMBS06.realtek.com.tw (10.21.1.56) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Thu, 24 Dec 2026 14:38:11 +0800
Received: from RTKEXHMBS04.realtek.com.tw ([fe80::5aa2:b7ac:bb55:c7b6]) by
 RTKEXHMBS04.realtek.com.tw ([fe80::5aa2:b7ac:bb55:c7b6%6]) with mapi id
 15.02.2562.058; Thu, 24 Dec 2026 14:38:11 +0800
From: Jack Yu <jack.yu@realtek.com>
To: Mark Brown <broonie@kernel.org>
CC: "lgirdwood@gmail.com" <lgirdwood@gmail.com>, "alsa-devel@alsa-project.org"
	<alsa-devel@alsa-project.org>, "lars@metafoo.de" <lars@metafoo.de>,
	"Flove(HsinFu)" <flove@realtek.com>, Oder Chiou <oder_chiou@realtek.com>,
	=?utf-8?B?U2h1bWluZyBb6IyD5pu46YqYXQ==?= <shumingf@realtek.com>,
	=?utf-8?B?RGVyZWsgW+aWueW+t+e+qV0=?= <derek.fang@realtek.com>
Subject: RE: [PATCH v2] ASoC: rt721-sdca: Add a control to disable impedance
 sensing
Thread-Topic: [PATCH v2] ASoC: rt721-sdca: Add a control to disable impedance
 sensing
Thread-Index: AQHdkQ3hp2rwvjcPQ0+7HvayQSEcj7dqnKOAgAEjM7A=
Date: Thu, 24 Dec 2026 06:38:11 +0000
Message-ID: <8f5c547bb1934d8793b7829c6342d8e2@realtek.com>
References: <20261221054107.1319836-1-jack.yu@realtek.com>
 <179806039725.962067.12044550769137347930.b4-review@b4>
In-Reply-To: <179806039725.962067.12044550769137347930.b4-review@b4>
Accept-Language: zh-TW, en-US
Content-Language: zh-TW
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-ID-Hash: RSFMEH3KSPQA6R4O2VHHKHNJUV24HWNB
X-Message-ID-Hash: RSFMEH3KSPQA6R4O2VHHKHNJUV24HWNB
X-MailFrom: jack.yu@realtek.com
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
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/RSFMEH3KSPQA6R4O2VHHKHNJUV24HWNB/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>

PiAtLS0tLU9yaWdpbmFsIE1lc3NhZ2UtLS0tLQ0KPiBGcm9tOiBNYXJrIEJyb3duIDxicm9vbmll
QGtlcm5lbC5vcmc+DQo+IFNlbnQ6IFRodXJzZGF5LCBEZWNlbWJlciAyNCwgMjAyNiA1OjEzIEFN
DQo+IFRvOiBKYWNrIFl1IDxqYWNrLnl1QHJlYWx0ZWsuY29tPg0KPiBDYzogYnJvb25pZUBrZXJu
ZWwub3JnOyBsZ2lyZHdvb2RAZ21haWwuY29tOyBhbHNhLWRldmVsQGFsc2EtcHJvamVjdC5vcmc7
DQo+IGxhcnNAbWV0YWZvby5kZTsgRmxvdmUoSHNpbkZ1KSA8ZmxvdmVAcmVhbHRlay5jb20+OyBP
ZGVyIENoaW91DQo+IDxvZGVyX2NoaW91QHJlYWx0ZWsuY29tPjsgU2h1bWluZyBb6IyD5pu46YqY
XSA8c2h1bWluZ2ZAcmVhbHRlay5jb20+Ow0KPiBEZXJlayBb5pa55b63576pXSA8ZGVyZWsuZmFu
Z0ByZWFsdGVrLmNvbT4NCj4gU3ViamVjdDogUmU6IFtQQVRDSCB2Ml0gQVNvQzogcnQ3MjEtc2Rj
YTogQWRkIGEgY29udHJvbCB0byBkaXNhYmxlIGltcGVkYW5jZQ0KPiBzZW5zaW5nDQo+IA0KPiAN
Cj4gRXh0ZXJuYWwgbWFpbCA6IFRoaXMgZW1haWwgb3JpZ2luYXRlZCBmcm9tIG91dHNpZGUgdGhl
IG9yZ2FuaXphdGlvbi4gRG8gbm90DQo+IHJlcGx5LCBjbGljayBsaW5rcywgb3Igb3BlbiBhdHRh
Y2htZW50cyB1bmxlc3MgeW91IHJlY29nbml6ZSB0aGUgc2VuZGVyIGFuZA0KPiBrbm93IHRoZSBj
b250ZW50IGlzIHNhZmUuDQo+IA0KPiANCj4gDQo+ID4gSFAgaW1wZWRhbmNlIHNlbnNpbmcgb2Yg
UlQ3MjFfUyAoQklUKDEwKSBvZiBSVDcyMV9IUF9BTVBfMkNIX0NBTDEpIGlzDQo+ID4gZW5hYmxl
ZCBieSB0aGUgamFjayBpbml0aWFsIHNldHRpbmdzLiBBZGQgYW4gIkltcGVkYW5jZSBTZW5zaW5n
DQo+ID4gRGlzYWJsZSBTd2l0Y2giIGNvbnRyb2wgc28gdGhhdCBpdCBjYW4gYmUgdHVybmVkIG9m
ZiBmb3IgZmFjdG9yeQ0KPiA+IHRlc3RzLiBUaGUgZGVmYXVsdCB2YWx1ZSAwIGxlYXZlcyB0aGUg
aGFyZHdhcmUgdW50b3VjaGVkLg0KPiANCj4gPiBAQCAtMjA3NSwxMCArMjExNywxNyBAQCBpbnQg
cnQ3MjFfc2RjYV9pb19pbml0KHN0cnVjdCBkZXZpY2UgKmRldiwNCj4gPiBzdHJ1Y3Qgc2R3X3Ns
YXZlICpzbGF2ZSkNCj4gPg0KPiA+ICAgICAgIHJ0NzIxX3NkY2FfZG1pY19wcmVzZXQocnQ3MjEp
Ow0KPiA+ICAgICAgIHJ0NzIxX3NkY2FfYW1wX3ByZXNldChydDcyMSk7DQo+ID4gLSAgICAgaWYg
KHJ0NzIxLT53Zl9pZCA9PSBSVDcyMV9TKQ0KPiA+ICsgICAgIGlmIChydDcyMS0+d2ZfaWQgPT0g
UlQ3MjFfUykgew0KPiA+ICAgICAgICAgICAgICAgcnQ3MjFfc2RjYV9qYWNrX3ByZXNldChydDcy
MSk7DQo+ID4gLSAgICAgZWxzZQ0KPiA+ICsNCj4gPiArICAgICAgICAgICAgIGlmIChydDcyMS0+
aW1wX29mZikNCj4gPiArICAgICAgICAgICAgICAgICAgICAgcnRfc2RjYV9pbmRleF91cGRhdGVf
Yml0cyhydDcyMS0+bWJxX3JlZ21hcCwNCj4gPiArDQo+IFJUNzIxX0NBUF9QT1JUX0NUUkwsDQo+
ID4gKw0KPiBSVDcyMV9IUF9BTVBfMkNIX0NBTDEsDQo+ID4gKyAgICAgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgICAgICAgICAgQklUKDEwKSwgMCk7DQo+IA0KPiBJZiB3ZSBvbmx5
IGRvIG9mZiB0aGVuIGlmIHRoZSBDT0RFQyByZWF0dGFjaGVzIHdpdGhvdXQgbG9vc2luZyBpdCdz
IHN0YXRlIGFuZCB0aGUNCj4gdXNlciB0dXJuZWQgdGhlIGNvbnRyb2wgb24gd2hpbGUgaXQgd2Fz
IGRldGFjaGVkIHdlIHdvbid0IHVwZGF0ZSB0aGUgcmVnaXN0ZXIuDQo+IElmIHRoZSBkZXZpY2Ug
ZGV0YWNoZXMgdGhlIHByZXNldCB3aWxsIHRha2UgY2FyZSBvZiBpdC4NCg0KVGhhbmtzIGZvciBw
b2ludGluZyBpdCBvdXQuIEknbGwgbWFrZSBydDcyMV9zZGNhX2lvX2luaXQoKSBhbHdheXMgd3Jp
dGUNCkJJVCgxMCkgYWNjb3JkaW5nIHRvIHRoZSBjb250cm9sIHZhbHVlIGFuZCBzZW5kIGEgdjMu
DQoNCj4gDQo+IC0tDQo+IE1hcmsgQnJvd24gPGJyb29uaWVAa2VybmVsLm9yZz4NCg==
