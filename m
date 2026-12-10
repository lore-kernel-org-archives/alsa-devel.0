Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08CED606A325
	for <alsa-devel@archiver.kernel.org>; Thu, 10 Dec 2026 09:02:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=qxoblAsC;
	dkim=pass (2048-bit key, unprotected) header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=vOZpz7JG
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id 8D55D60246;
	Thu, 10 Dec 2026 10:02:19 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz 8D55D60246
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1796893349;
	bh=/xz/0BGZ7zNFrJOdy2d6MYvVh7eOACXLSRj6bdjTPYA=;
	h=From:To:CC:Subject:Date:References:In-Reply-To:List-Id:
	 List-Archive:List-Help:List-Owner:List-Post:List-Subscribe:
	 List-Unsubscribe:From;
	b=qxoblAsCI/FFNASZk/xgK4QOEXKu8OSzg9bg8BSaHRfvWBFnK64XOQRpGRdESIRWS
	 3WuEIbCNjHKbZxk5qWILTx6FNHeU/Sg3aB9f5w+202S3uy2G1dtgVVU8cgwbtauYtB
	 kGY8WJZqSQXoE1T3gfmwqtcm06XWE3ZeZ9R/+cfQ=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 9573DF806B8; Thu, 10 Dec 2026 10:01:55 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id 5BA82F806BD;
	Thu, 10 Dec 2026 10:01:55 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 4A864F804D6; Thu, 10 Dec 2026 10:01:49 +0100 (CET)
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Spam-Level: 
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
Authentication-Results: alsa1.perex.cz; arc=none smtp.remote-ip=211.75.126.72
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1796893306;
	b=lVMJbKwvO436dU4ICWupqBWobi5tvc1a/rPRiraxWZHAMDbFBnGCX2fFhPW8QbOi64Dj
	 9to9NN3kjf/8z8PIcINVa9BmUe5MWdR6NdHVaDKjN1NTB/oET++5yTyiIeXvMdtIh4Te/
	 D2oYBqpMhPkrDXmm3uKZc1D14nYOnPQe3AcpPqiS/R0ylMKBsYKV/XhOmkgygoizEZ/bm
	 t9hEyDqyat0V3Pwf7llHehvySA0YZ0Nhg+Ge/ym0jGM7uPf9TtXYVzfRifVsym/F7Hg1i
	 +uEpDjqAuIydTQiL+FcBWCjrEV9uSMFc+gAjCCSwvq8GKg5yPAUtms0N7c2POIIdXoQ==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1796893306;
	h=DKIM-Signature:From:To:Subject:Date:Message-ID:MIME-Version;
	bh=/xz/0BGZ7zNFrJOdy2d6MYvVh7eOACXLSRj6bdjTPYA=;
	b=jqJ1+170qq9SMB06GeDt+t6vh/VdhyWt4sEABtZ979qghCEVQ/b8dhJR0ZAFSmfJp2mf
	 o3dDUvLbo0auIRBnaDrnAwTrqAteVNuXYlXsGKTOwN2HBwhPPA9kp+fvCGDxvvNs6Gafb
	 IDU5n2sr/PLkLq8HqQqx/0kasm/oB7CQWrXvH7rp0fFB0AAe8YB/D7Gnxil/EDyGhUFSp
	 Q/QrnQ7FE6MEfcmQKPfRKd5m/BniQ5QLd1869PJPNMtgtaj8qwe5mWkdtASj1MIZqjXoQ
	 LrJ/zsC0/k+yOO3tJXvAGRLOqJI48hSsBKVBx9IMyPRgwUgp5JPXJcBI4oY8Ni3DhjQ==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	dkim=pass header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256
 header.s=dkim header.b=vOZpz7JG;
	arc=none smtp.remote-ip=211.75.126.72
Received: from rtits2.realtek.com.tw (rtits2.realtek.com [211.75.126.72])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest
 SHA256)
	(No client certificate requested)
	by alsa1.perex.cz (Postfix) with ESMTPS id 4F351F8021D
	for <alsa-devel@alsa-project.org>; Thu, 10 Dec 2026 10:01:42 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz 4F351F8021D
Authentication-Results: alsa1.perex.cz;
	dkim=pass (2048-bit key,
 unprotected) header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256
 header.s=dkim header.b=vOZpz7JG
X-SpamFilter-By: ArmorX SpamTrap 5.80 with qID 6BA91YnH43527135,
 This message is accepted by code: ctloc85258
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=realtek.com; s=dkim;
	t=1796893294; bh=/xz/0BGZ7zNFrJOdy2d6MYvVh7eOACXLSRj6bdjTPYA=;
	h=From:To:CC:Subject:Date:Message-ID:References:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	b=vOZpz7JGrweuBpvP2deyUIm54Qvc+ZiNSTCIKUr02ktVprbbw6i9k9SnYUbZ3gygn
	 8bjxLgZiGXAhSkzYF/kDivXUBKEdFT03u5qGRWMUn6VNYA5QAczanx0dF527S2UDHr
	 fO/gu3UaaWmc4R/dAytk+x1pIpOmAw8e5Si+Ir1xk/mMrzLXaS1w7c4qVRd1nD1GqY
	 eNUwyY/HPigLA82YR793TLm5K3zxS7I9nCPt1ZjdFOmkvG4CZinlnDqLLSedAnomNm
	 8TPlv0W4FjZ9/9WSeeSI6pu0IAjn0PFRevleoMnmVAEqaUcxFF4tsag+uriAPzkYKv
	 nLG0g0ITozzqA==
Received: from mail.realtek.com (rtkexhmbs02.realtek.com.tw[172.21.6.41])
	by rtits2.realtek.com.tw (8.15.2/3.29/5.94) with ESMTPS id 6BA91YnH43527135
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Thu, 10 Dec 2026 17:01:34 +0800
Received: from RTKEXHMBS06.realtek.com.tw (10.21.1.56) by
 RTKEXHMBS02.realtek.com.tw (172.21.6.41) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Thu, 10 Dec 2026 17:01:34 +0800
Received: from RTKEXHMBS04.realtek.com.tw (10.21.1.54) by
 RTKEXHMBS06.realtek.com.tw (10.21.1.56) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Thu, 10 Dec 2026 17:01:33 +0800
Received: from RTKEXHMBS04.realtek.com.tw ([fe80::cbac:f2e0:cd15:744c]) by
 RTKEXHMBS04.realtek.com.tw ([fe80::cbac:f2e0:cd15:744c%6]) with mapi id
 15.02.2562.056; Thu, 10 Dec 2026 17:01:33 +0800
From: Jack Yu <jack.yu@realtek.com>
To: Mark Brown <broonie@kernel.org>
CC: "lgirdwood@gmail.com" <lgirdwood@gmail.com>, "alsa-devel@alsa-project.org"
	<alsa-devel@alsa-project.org>, "lars@metafoo.de" <lars@metafoo.de>,
	"Flove(HsinFu)" <flove@realtek.com>, Oder Chiou <oder_chiou@realtek.com>,
	=?utf-8?B?U2h1bWluZyBb6IyD5pu46YqYXQ==?= <shumingf@realtek.com>,
	=?utf-8?B?RGVyZWsgW+aWueW+t+e+qV0=?= <derek.fang@realtek.com>
Subject: RE: [PATCH] ASoC: rt1320-sdw: use ACPI SDCA init table on MSI MS-2631
Thread-Topic: [PATCH] ASoC: rt1320-sdw: use ACPI SDCA init table on MSI
 MS-2631
Thread-Index: AQHdgvVbuUK2ECCTxEiSTaE6FEY1W7dMjUSAgAl2WiA=
Date: Thu, 10 Dec 2026 09:01:32 +0000
Message-ID: <8d34fcd2b349410ba1de06df4880f9c7@realtek.com>
References: <20261203071017.3129092-1-jack.yu@realtek.com>
 <179640177573.164407.14021193666479383923.b4-review@b4>
In-Reply-To: <179640177573.164407.14021193666479383923.b4-review@b4>
Accept-Language: zh-TW, en-US
Content-Language: zh-TW
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-ID-Hash: AXNPHEKGGUEUV3CPXB6ZAHAISGKEWEJD
X-Message-ID-Hash: AXNPHEKGGUEUV3CPXB6ZAHAISGKEWEJD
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
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/AXNPHEKGGUEUV3CPXB6ZAHAISGKEWEJD/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>

DQo+IC0tLS0tT3JpZ2luYWwgTWVzc2FnZS0tLS0tDQo+IEZyb206IE1hcmsgQnJvd24gPGJyb29u
aWVAa2VybmVsLm9yZz4NCj4gU2VudDogU2F0dXJkYXksIERlY2VtYmVyIDUsIDIwMjYgMTI6MzAg
QU0NCj4gVG86IEphY2sgWXUgPGphY2sueXVAcmVhbHRlay5jb20+DQo+IENjOiBicm9vbmllQGtl
cm5lbC5vcmc7IGxnaXJkd29vZEBnbWFpbC5jb207IGFsc2EtZGV2ZWxAYWxzYS1wcm9qZWN0Lm9y
ZzsNCj4gbGFyc0BtZXRhZm9vLmRlOyBGbG92ZShIc2luRnUpIDxmbG92ZUByZWFsdGVrLmNvbT47
IE9kZXIgQ2hpb3UNCj4gPG9kZXJfY2hpb3VAcmVhbHRlay5jb20+OyBTaHVtaW5nIFvojIPmm7jp
iphdIDxzaHVtaW5nZkByZWFsdGVrLmNvbT47DQo+IERlcmVrIFvmlrnlvrfnvqldIDxkZXJlay5m
YW5nQHJlYWx0ZWsuY29tPg0KPiBTdWJqZWN0OiBSZTogW1BBVENIXSBBU29DOiBydDEzMjAtc2R3
OiB1c2UgQUNQSSBTRENBIGluaXQgdGFibGUgb24gTVNJDQo+IE1TLTI2MzENCj4gDQo+IA0KPiBF
eHRlcm5hbCBtYWlsIDogVGhpcyBlbWFpbCBvcmlnaW5hdGVkIGZyb20gb3V0c2lkZSB0aGUgb3Jn
YW5pemF0aW9uLiBEbyBub3QNCj4gcmVwbHksIGNsaWNrIGxpbmtzLCBvciBvcGVuIGF0dGFjaG1l
bnRzIHVubGVzcyB5b3UgcmVjb2duaXplIHRoZSBzZW5kZXIgYW5kDQo+IGtub3cgdGhlIGNvbnRl
bnQgaXMgc2FmZS4NCj4gDQo+IA0KPiANCj4gaiBJbnNlcnQgeW91ciBjb21tZW50cyB1bmRlciB0
aGUgcmVsZXZhbnQgbGluZXMgb2YgY29kZS4gTGluZXMgIyBzdGFydGluZyB3aXRoDQo+ICI+ICIg
YXJlIHF1b3RlZCBkaWZmIGNvbnRleHQgYW5kIGxpbmVzIHN0YXJ0aW5nICMgd2l0aCAifCAiIGFy
ZSBjb21tZW50cyBmcm9tDQo+IG90aGVyIHJldmlld2Vycywgb3IgeW91ciBvd24gdGhhdCB3ZXJl
ICMgYWxyZWFkeSBzZW50OyB0aGVzZSBhcmUgbm90IHNlbnQuDQo+IEV2ZXJ5dGhpbmcgeW91IHR5
cGUgaXMgc2VudCAjIGV4YWN0bHkgYXMgd3JpdHRlbiBhbmQgd2hlcmUgeW91IHdyb3RlIGl0IC0t
DQo+IGluY2x1ZGluZyBhbnkgdHJhaWxlciAjIChSZXZpZXdlZC1ieTosIGV0Yy4pIHlvdSBwbGFj
ZSBpbmxpbmUuIFRoZSBvbmx5IGNoYW5nZQ0KPiBtYWRlIG9uICMgc2VuZCBpcyB0byBkcm9wIHF1
b3RlZCBkaWZmIGxlZnQgYmVsb3cgeW91ciBsYXN0IGNvbW1lbnQ7IHF1b3RlZCAjDQo+IGNvbnRl
eHQgeW91IGtlZXAgYWJvdmUgYSBjb21tZW50IGlzIHNlbnQgYXMtaXMuIFRyaW0gZnJlZWx5Lg0K
PiAjIFRvIGRpc2NhcmQgYSBydW4gb2YgcXVvdGVkIGNvbnRleHQgd2l0aG91dCBkZWxldGluZyBp
dCBieSBoYW5kLCBwdXQgIw0KPiAiPi0tY3V0LS0iIGFsb25lIG9uIGEgbGluZSAtLSBldmVyeXRo
aW5nIHF1b3RlZCBhYm92ZSBpdCBiYWNrIHRvIHlvdXIgbGFzdCAjIG5vdGUNCj4gaXMgZHJvcHBl
ZCB3aGVuIHlvdSBzZW5kLg0KPiAjDQo+ID4gT24gdGhlIE1TSSBTdGVhbHRoIDE2IEFJKyAoTVMt
MjYzMSksIHRoZSBSVDEzMjAgYW1wbGlmaWVycyBzdGF5IHNpbGVudA0KPiA+IGFmdGVyIGEgY29s
ZCBib290LiBUaGUgZ2VuZXJpYyBydDEzMjBfdmNfYmxpbmRfd3JpdGVbXSBwcmVzZXQgZG9lcyBu
b3QNCj4gPiBtYXRjaCB0aGlzIGJvYXJkOyB0aGUgQklPUyBwcm92aWRlcyBhIGJvYXJkLXNwZWNp
ZmljIFNEQ0EgaW5pdGlhbA0KPiA+IHNldHRpbmdzLg0KPiA+IEFkZCBhIERNSSBxdWlyayB0byBh
cHBseSB0aGUgQUNQSSB0YWJsZSBpbnN0ZWFkLCB3aXRoIHRoZSBzYW1lIFBERTIzDQo+ID4gc2Vx
dWVuY2luZyBhcyB0aGUgZ2VuZXJpYyBwcmVzZXQsIGZhbGxpbmcgYmFjayB0byBpdCBpZiBubyB0
YWJsZSBleGlzdHMuDQo+IA0KPiA+IEBAIC0yNTkwLDYgKzI3NTAsMTAgQEAgc3RhdGljIGludCBy
dDEzMjBfaW9faW5pdChzdHJ1Y3QgZGV2aWNlICpkZXYsIHN0cnVjdA0KPiBzZHdfc2xhdmUgKnNs
YXZlKQ0KPiA+ICAgICAgICAgICAgICAgICovDQo+ID4gICAgICAgICAgICAgICAvKiB1cGRhdGUg
Y291bnQgb2YgcGFyZW50ICdhY3RpdmUnIGNoaWxkcmVuICovDQo+ID4gICAgICAgICAgICAgICBw
bV9ydW50aW1lX3NldF9hY3RpdmUoJnNsYXZlLT5kZXYpOw0KPiA+ICsgICAgICAgICAgICAgaWYg
KHJ0MTMyMC0+dXNlX2FjcGlfaW5pdF90YWJsZSkgew0KPiA+ICsgICAgICAgICAgICAgICAgICAg
ICBydDEzMjBfc29mdF9yZXNldChydDEzMjApOw0KPiA+ICsgICAgICAgICAgICAgICAgICAgICBm
b3JjZV9wcmVzZXQgPSB0cnVlOw0KPiANCj4gSXQncyBhIGJpdCBtb3JlIGNvbXBsZXggdGhhbiB0
aGlzLCBzZWUgMDRjM2VlMGY1ZDE1IChBU29DOiBydDEzMjA6IGF2b2lkDQo+IHJlLWluaXRpYWxp
emUgaW4gYWR2YW5jZWQgbW9kZSkgZm9yIGlzc3VlcyBhcm91bmQgbm90IHJlc2V0dGluZyB3aGVu
IHdlIGRvbid0DQo+IG5lZWQgdG8gLSB3ZSBtaWdodCBoYXZlIHN0YXRlIHdlIGNhbid0IGVhc2ls
eSByZXVzZS4NCg0KVGhhbmtzIGZvciBwb2ludGluZyB0byAwNGMzZWUwZjVkMTUuIEkgZG9uJ3Qg
dGhpbmsgdGhlIHJlc2V0IGNvbmZsaWN0cw0Kd2l0aCBpdCBoZXJlOg0KDQotIDA0YzNlZTBmNWQx
NSBwcmVzZXJ2ZXMgdGhlIGFkdmFuY2VkIChEU1ApIG1vZGUgc3RhdGUgYWNyb3NzIHdhcm0NCiAg
cmVib290cy4gT24gdGhlIE1TSSBTdGVhbHRoIDE2IEFJKyAoTVMtMjYzMSksIExpbnV4IG9ubHkg
c3VwcG9ydHMgdGhlDQogIERTUCBieXBhc3MgbW9kZSwgc28gdGhlcmUgaXMgbm8gYWR2YW5jZWQt
bW9kZSBzdGF0ZSB0byBwcmVzZXJ2ZS4NCg0KLSBPbiB0aGlzIG1hY2hpbmUgRlVOQ1RJT05fTkVF
RFNfSU5JVElBTElaQVRJT04gaXMgbm90IHJlbGlhYmxlOiB0aGUNCiAgYW1wcyBzdGF5IHBvd2Vy
ZWQgYWNyb3NzIHNodXRkb3duIGFuZCBrZWVwIHN0YWxlIHN0YXRlLCByZXBvcnRpbmcNCiAgZnVu
Y19zdGF0dXM9MHg0MSB3aXRoIHRoZSBzcGVha2VycyBzaWxlbnQuIE9ubHkgYSBmdWxsIEVDIHJl
c2V0DQogIGJyaW5ncyB0aGVtIGJhY2sgdG8gMHg2MS4NCg0KU28gdGhlIHJlc2V0IG9uIGZpcnN0
IGF0dGFjaCBpcyBuZWVkZWQgdG8gc3RhcnQgZnJvbSBhIGtub3duIHN0YXRlLg0KSXQgaXMgbGlt
aXRlZCB0byBNUy0yNjMxIGJ5IHRoZSBETUkgcXVpcms7IG90aGVyIHBsYXRmb3JtcyBzdGlsbCBr
ZWVwIHRoZQ0KYmVoYXZpb3VyIGZyb20gMDRjM2VlMGY1ZDE1Lg0KDQoNCj4gDQo+IC0tDQo+IE1h
cmsgQnJvd24gPGJyb29uaWVAa2VybmVsLm9yZz4NCg==
