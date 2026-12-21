Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA1A4606A31A
	for <alsa-devel@archiver.kernel.org>; Mon, 21 Dec 2026 05:35:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=LqDMdKMW;
	dkim=pass (2048-bit key) header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=TV3iBNOX
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id E054A60200;
	Mon, 21 Dec 2026 06:35:09 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz E054A60200
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1797831319;
	bh=01b9GfNjKCFmGstiEFVic15je500W5e9C1Z/i/zZ33c=;
	h=From:To:CC:Subject:Date:References:In-Reply-To:List-Id:
	 List-Archive:List-Help:List-Owner:List-Post:List-Subscribe:
	 List-Unsubscribe:From;
	b=LqDMdKMWJEEYdEi5wXMtqcZ13a7zMa31+c+3n6+qyKsvDZwcx1gqf9CouCm+ru2Q3
	 yTek6Naj8mtJLIzhrh2geA+q+EEC3iGt76tL/pz3Scd96IMynENTSjZmdv4A3EdBLw
	 0PPdxNaTz1G9X2SXZ3zVd6RmisHoOK1DR7+BqnRc=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id DE130F8061B; Mon, 21 Dec 2026 06:34:45 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id BBBADF8061D;
	Mon, 21 Dec 2026 06:34:45 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 8380EF80557; Mon, 21 Dec 2026 06:34:39 +0100 (CET)
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Spam-Level: 
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
Authentication-Results: alsa1.perex.cz; arc=none smtp.remote-ip=211.75.126.72
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1797831277;
	b=HItb+24FPxViqYAMkXiTN2WGe+jzqkqdXBVPjvwQlI4DKkxeOZaWnaQJR0d1IDGcFmOG
	 R+XQYYCsGjE0SktN1b3FneVeuxOLZbTLuMf7vFvy+/dfG9lDza7VhqvYwiiB7QTW4eYwn
	 exeEh3ey8x+RZ8l60x6NaGPGrb3Gx/0HbZaOd48W1AqYxEyBb5epedxjVs2Sl0R9RFtqJ
	 UisCbrw001DuUGnkVzn46HnEq0Hp3G8TsSd5NfHn3RDmUsY7hwiVSLLUDqxJajImIjiaF
	 YKgXSXLfCAL5HKc8bKDy6qQbPVrwXNUpAkWUs20M5gbi116Cv+7Uh0okxPIrUd+2ozw==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1797831277;
	h=DKIM-Signature:From:To:Subject:Date:Message-ID:MIME-Version;
	bh=01b9GfNjKCFmGstiEFVic15je500W5e9C1Z/i/zZ33c=;
	b=RlFKsKXJ/tb6GcI+E1auDyxYJIBwsuOs6f/ilinPIoJxcJ+rkFczgoBoeTd1N1Wlv3GH
	 8JUi3NsnSlnm2zsIvOXvOCWhshDrr7MYShKGThz0/go9W6qJTL8O3v1zdKCMOi3aAu9ZT
	 1+90YHuSlxfw3p1QHzatvdY75EKfGZtGODb03ERppN7yT1tXgoOEquYlz3tfBZgptPvnn
	 6MiHUvvJzKnJbo1o2BjxLdY5dj/nRstbvO3Dav2wSoB6fLQ+JGREjz1Tb5q7Zw7hXo+Gg
	 ei5M4QDRDmiqCjzj9BfVHuTO9qiobp8k5fmTwbPq8R3r+ce71TukNm4UkOj9xX1kd0w==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	dkim=pass header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256
 header.s=dkim header.b=TV3iBNOX;
	arc=none smtp.remote-ip=211.75.126.72
Received: from rtits2.realtek.com.tw (rtits2.realtek.com [211.75.126.72])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest
 SHA256)
	(No client certificate requested)
	by alsa1.perex.cz (Postfix) with ESMTPS id 10167F804E5
	for <alsa-devel@alsa-project.org>; Mon, 21 Dec 2026 06:34:35 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz 10167F804E5
Authentication-Results: alsa1.perex.cz;
	dkim=pass (2048-bit key,
 unprotected) header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256
 header.s=dkim header.b=TV3iBNOX
X-SpamFilter-By: ArmorX SpamTrap 5.80 with qID 6BL5YRpoC414884,
 This message is accepted by code: ctloc85258
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=realtek.com; s=dkim;
	t=1797831267; bh=01b9GfNjKCFmGstiEFVic15je500W5e9C1Z/i/zZ33c=;
	h=From:To:CC:Subject:Date:Message-ID:References:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	b=TV3iBNOXO7E3U2R/1J81AAhpGrjF037m73ce2lyYhfvY7rAxkRDe0ntINAQiOS6FU
	 nzStZ99uN0WJLpaFS/8B+ME6/bwC5fWk+ncUvqxvmz8vQnSeKqSlJVEJyj85WknGM0
	 VNruAf2B1Vk7qXZLD8Lc1TFFDzmmf0fzVhYi1/5S6IHvg1W73kJR0xloMNAnYMiTvP
	 MNXmOnQ7gUhsTeLLfYljZJliEiKQZI7bKOUNwb+TVwB+lmavCyG15WOeYQ+iKo9FEW
	 buqYrDk/o9avpx0Pb7EzLeTH/VEU8CrD5ItmSD9M4INE11RHxZ/UefFwPBWoCDJCkY
	 Ln1GNpMDOVToA==
Received: from mail.realtek.com (rtkexhmbs04.realtek.com.tw[10.21.1.54])
	by rtits2.realtek.com.tw (8.15.2/3.29/5.94) with ESMTPS id 6BL5YRpoC414884
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Mon, 21 Dec 2026 13:34:27 +0800
Received: from RTKEXHMBS04.realtek.com.tw (10.21.1.54) by
 RTKEXHMBS04.realtek.com.tw (10.21.1.54) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 21 Dec 2026 13:34:27 +0800
Received: from RTKEXHMBS04.realtek.com.tw ([fe80::5aa2:b7ac:bb55:c7b6]) by
 RTKEXHMBS04.realtek.com.tw ([fe80::5aa2:b7ac:bb55:c7b6%6]) with mapi id
 15.02.2562.058; Mon, 21 Dec 2026 13:34:27 +0800
From: Jack Yu <jack.yu@realtek.com>
To: Jack Yu <jack.yu@realtek.com>, "broonie@kernel.org" <broonie@kernel.org>,
	"lgirdwood@gmail.com" <lgirdwood@gmail.com>
CC: "alsa-devel@alsa-project.org" <alsa-devel@alsa-project.org>,
	"lars@metafoo.de" <lars@metafoo.de>, "Flove(HsinFu)" <flove@realtek.com>,
	Oder Chiou <oder_chiou@realtek.com>, =?big5?B?U2h1bWluZyBbrVOu0bvKXQ==?=
	<shumingf@realtek.com>, =?big5?B?RGVyZWsgW6TovHe4cV0=?=
	<derek.fang@realtek.com>
Subject: RE: [PATCH] ASoC: rt721-sdca: Add a kcontrol to adjust impedance
 sensing
Thread-Topic: [PATCH] ASoC: rt721-sdca: Add a kcontrol to adjust impedance
 sensing
Thread-Index: AQHdjrCLCbkZT9tpBkCUOSS0ZxX6Ubdm/Cfw
Date: Mon, 21 Dec 2026 05:34:27 +0000
Message-ID: <f5c8e8d53e76466cbef5553c97e87761@realtek.com>
References: <20261218052756.1072010-1-jack.yu@realtek.com>
In-Reply-To: <20261218052756.1072010-1-jack.yu@realtek.com>
Accept-Language: zh-TW, en-US
Content-Language: zh-TW
Content-Type: text/plain; charset="big5"
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-ID-Hash: 5RI3PYXF6YAYXCCE3HRTGJTA7LLDD33A
X-Message-ID-Hash: 5RI3PYXF6YAYXCCE3HRTGJTA7LLDD33A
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
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/5RI3PYXF6YAYXCCE3HRTGJTA7LLDD33A/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>

SGkgTWFyaywNCg0KUGxlYXNlIGRyb3AgdGhpcyBwYXRjaC4gSSB3aWxsIHNlbmQgYSB2MiB3aXRo
IGEgbmV3IHN1YmplY3Q6DQoNCiAgQVNvQzogcnQ3MjEtc2RjYTogQWRkIGEgY29udHJvbCB0byBk
aXNhYmxlIGltcGVkYW5jZSBzZW5zaW5nDQoNClRoZSB2MiByZW5hbWVzIHRoZSBjb250cm9sIHRv
ICJJbXBlZGFuY2UgU2Vuc2luZyBEaXNhYmxlIFN3aXRjaCIsDQprZWVwcyB0aGUgc2V0dGluZyBh
Y3Jvc3MgcmUtaW5pdGlhbGl6YXRpb24sIGFuZCBmaXhlcyB0aGUgcmV0dXJuDQp2YWx1ZXMgb2Yg
dGhlIHB1dCBjYWxsYmFjay4gDQpUaGFua3MuDQoNClJlZ2FyZHMsDQpKYWNrDQoNCj4gLS0tLS1P
cmlnaW5hbCBNZXNzYWdlLS0tLS0NCj4gRnJvbTogamFjay55dUByZWFsdGVrLmNvbSA8amFjay55
dUByZWFsdGVrLmNvbT4NCj4gU2VudDogRnJpZGF5LCBEZWNlbWJlciAxOCwgMjAyNiAxOjI4IFBN
DQo+IFRvOiBicm9vbmllQGtlcm5lbC5vcmc7IGxnaXJkd29vZEBnbWFpbC5jb20NCj4gQ2M6IGFs
c2EtZGV2ZWxAYWxzYS1wcm9qZWN0Lm9yZzsgbGFyc0BtZXRhZm9vLmRlOyBGbG92ZShIc2luRnUp
DQo+IDxmbG92ZUByZWFsdGVrLmNvbT47IE9kZXIgQ2hpb3UgPG9kZXJfY2hpb3VAcmVhbHRlay5j
b20+OyBTaHVtaW5nIFutU67RDQo+ILvKXSA8c2h1bWluZ2ZAcmVhbHRlay5jb20+OyBEZXJlayBb
pOi8d7hxXSA8ZGVyZWsuZmFuZ0ByZWFsdGVrLmNvbT47DQo+IEphY2sgWXUgPGphY2sueXVAcmVh
bHRlay5jb20+DQo+IFN1YmplY3Q6IFtQQVRDSF0gQVNvQzogcnQ3MjEtc2RjYTogQWRkIGEga2Nv
bnRyb2wgdG8gYWRqdXN0IGltcGVkYW5jZSBzZW5zaW5nDQo+IA0KPiBGcm9tOiBKYWNrIFl1IDxq
YWNrLnl1QHJlYWx0ZWsuY29tPg0KPiANCj4gS2NvbnRyb2wgIkltcGVkYW5jZSBTZW5zaW5nIE9u
T2ZmIiBpcyBhZGRlZCB0byBzdXBwb3J0IGltcGVkYW5jZSBzZW5zaW5nDQo+IGFkanVzdG1lbnQu
DQo+IA0KPiBTaWduZWQtb2ZmLWJ5OiBKYWNrIFl1IDxqYWNrLnl1QHJlYWx0ZWsuY29tPg0KPiAt
LS0NCj4gIHNvdW5kL3NvYy9jb2RlY3MvcnQ3MjEtc2RjYS5jIHwgNDUNCj4gKysrKysrKysrKysr
KysrKysrKysrKysrKysrKysrKysrKysNCj4gIHNvdW5kL3NvYy9jb2RlY3MvcnQ3MjEtc2RjYS5o
IHwgIDEgKw0KPiAgMiBmaWxlcyBjaGFuZ2VkLCA0NiBpbnNlcnRpb25zKCspDQo+IA0KPiBkaWZm
IC0tZ2l0IGEvc291bmQvc29jL2NvZGVjcy9ydDcyMS1zZGNhLmMgYi9zb3VuZC9zb2MvY29kZWNz
L3J0NzIxLXNkY2EuYw0KPiBpbmRleCA4YmNhNmI1NTM5NzcuLjY4ZTA1ZmRlMjlmYiAxMDA2NDQN
Cj4gLS0tIGEvc291bmQvc29jL2NvZGVjcy9ydDcyMS1zZGNhLmMNCj4gKysrIGIvc291bmQvc29j
L2NvZGVjcy9ydDcyMS1zZGNhLmMNCj4gQEAgLTEwNTQsNiArMTA1NCw0OSBAQCBzdGF0aWMgaW50
IHJ0NzIxX3NkY2FfZnUwZl9jYXB0dXJlX3B1dChzdHJ1Y3QNCj4gc25kX2tjb250cm9sICprY29u
dHJvbCwNCj4gIAlyZXR1cm4gY2hhbmdlZDsNCj4gIH0NCj4gDQo+ICtzdGF0aWMgaW50IHJ0NzIx
X2ltcF9vbm9mZl9nZXQoc3RydWN0IHNuZF9rY29udHJvbCAqa2NvbnRyb2wsDQo+ICsJCQlzdHJ1
Y3Qgc25kX2N0bF9lbGVtX3ZhbHVlICp1Y29udHJvbCkgew0KPiArCXN0cnVjdCBzbmRfc29jX2Nv
bXBvbmVudCAqY29tcG9uZW50ID0gc25kX2tjb250cm9sX2NoaXAoa2NvbnRyb2wpOw0KPiArCXN0
cnVjdCBydDcyMV9zZGNhX3ByaXYgKnJ0NzIxID0NCj4gK3NuZF9zb2NfY29tcG9uZW50X2dldF9k
cnZkYXRhKGNvbXBvbmVudCk7DQo+ICsNCj4gKwl1Y29udHJvbC0+dmFsdWUuaW50ZWdlci52YWx1
ZVswXSA9IHJ0NzIxLT5pbXBfb2ZmOw0KPiArDQo+ICsJcmV0dXJuIDA7DQo+ICt9DQo+ICsNCj4g
K3N0YXRpYyBpbnQgcnQ3MjFfaW1wX29ub2ZmX3B1dChzdHJ1Y3Qgc25kX2tjb250cm9sICprY29u
dHJvbCwNCj4gKwkJc3RydWN0IHNuZF9jdGxfZWxlbV92YWx1ZSAqdWNvbnRyb2wpDQo+ICt7DQo+
ICsJc3RydWN0IHNuZF9zb2NfY29tcG9uZW50ICpjb21wb25lbnQgPSBzbmRfa2NvbnRyb2xfY2hp
cChrY29udHJvbCk7DQo+ICsJc3RydWN0IHJ0NzIxX3NkY2FfcHJpdiAqcnQ3MjEgPQ0KPiBzbmRf
c29jX2NvbXBvbmVudF9nZXRfZHJ2ZGF0YShjb21wb25lbnQpOw0KPiArCWludCBwcmV2X2ltcF9v
ZmYsIGNoYW5nZWQgPSAwLCByZXQ7DQo+ICsNCj4gKwlpZiAoIXJ0NzIxLT5od19pbml0KQ0KPiAr
CQlyZXR1cm4gMDsNCj4gKw0KPiArCXJldCA9IHBtX3J1bnRpbWVfcmVzdW1lX2FuZF9nZXQoY29t
cG9uZW50LT5kZXYpOw0KPiArCWlmIChyZXQgPCAwKQ0KPiArCQlyZXR1cm4gcmV0Ow0KPiArDQo+
ICsJcHJldl9pbXBfb2ZmID0gcnQ3MjEtPmltcF9vZmY7DQo+ICsJcnQ3MjEtPmltcF9vZmYgPSB1
Y29udHJvbC0+dmFsdWUuaW50ZWdlci52YWx1ZVswXTsNCj4gKw0KPiArCWlmIChydDcyMS0+aW1w
X29mZiA9PSAxKQ0KPiArCQlydF9zZGNhX2luZGV4X3VwZGF0ZV9iaXRzKHJ0NzIxLT5tYnFfcmVn
bWFwLA0KPiBSVDcyMV9DQVBfUE9SVF9DVFJMLA0KPiArCQkJUlQ3MjFfSFBfQU1QXzJDSF9DQUwx
LCAweDA0MDAsIDB4MDAwMCk7DQo+ICsJZWxzZQ0KPiArCQlydF9zZGNhX2luZGV4X3VwZGF0ZV9i
aXRzKHJ0NzIxLT5tYnFfcmVnbWFwLA0KPiBSVDcyMV9DQVBfUE9SVF9DVFJMLA0KPiArCQkJUlQ3
MjFfSFBfQU1QXzJDSF9DQUwxLCAweDA0MDAsIDB4MDQwMCk7DQo+ICsNCj4gKwljaGFuZ2VkID0g
KHJ0NzIxLT5pbXBfb2ZmICE9IHByZXZfaW1wX29mZikgPyAxIDogMDsNCj4gKw0KPiArCXBtX3J1
bnRpbWVfbWFya19sYXN0X2J1c3koY29tcG9uZW50LT5kZXYpOw0KPiArCXBtX3J1bnRpbWVfcHV0
X2F1dG9zdXNwZW5kKGNvbXBvbmVudC0+ZGV2KTsNCj4gKw0KPiArCXJldHVybiBjaGFuZ2VkOw0K
PiArfQ0KPiArDQo+ICBzdGF0aWMgaW50IHJ0NzIxX3NkY2FfZnVfaW5mbyhzdHJ1Y3Qgc25kX2tj
b250cm9sICprY29udHJvbCwNCj4gIAlzdHJ1Y3Qgc25kX2N0bF9lbGVtX2luZm8gKnVpbmZvKQ0K
PiAgew0KPiBAQCAtMTE3MSw2ICsxMjE0LDggQEAgc3RhdGljIGNvbnN0IHN0cnVjdCBzbmRfa2Nv
bnRyb2xfbmV3DQo+IHJ0NzIxc19zZGNhX2NvbnRyb2xzW10gPSB7DQo+ICAJCVNEV19TRENBX0NU
TChGVU5DX05VTV9BTVAsIFJUNzIxX1NEQ0FfRU5UX1VTRVJfRlUwNiwNCj4gIAkJCVJUNzIxX1NE
Q0FfQ1RMX0ZVX1ZPTFVNRSwgQ0hfUiksIDAsIDB4NTcsIDAsDQo+ICAJCXJ0NzIxX3NkY2Ffc2V0
X2dhaW5fZ2V0LCBydDcyMV9zZGNhX3NldF9nYWluX3B1dCwgb3V0X3ZvbF90bHZfcyksDQo+ICsJ
U09DX1NJTkdMRV9FWFQoIkltcGVkYW5jZSBTZW5zaW5nIE9uT2ZmIiwgU05EX1NPQ19OT1BNLCAw
LCAxLCAwLA0KPiArCQlydDcyMV9pbXBfb25vZmZfZ2V0LCBydDcyMV9pbXBfb25vZmZfcHV0KSwN
Cj4gIH07DQo+IA0KPiAgc3RhdGljIGNvbnN0IHN0cnVjdCBzbmRfa2NvbnRyb2xfbmV3IHJ0NzIx
dV9zZGNhX2NvbnRyb2xzW10gPSB7IGRpZmYgLS1naXQNCj4gYS9zb3VuZC9zb2MvY29kZWNzL3J0
NzIxLXNkY2EuaCBiL3NvdW5kL3NvYy9jb2RlY3MvcnQ3MjEtc2RjYS5oIGluZGV4DQo+IDJhZTY4
Y2UzZmRlMi4uYjU5NGZkOTcyMTlmIDEwMDY0NA0KPiAtLS0gYS9zb3VuZC9zb2MvY29kZWNzL3J0
NzIxLXNkY2EuaA0KPiArKysgYi9zb3VuZC9zb2MvY29kZWNzL3J0NzIxLXNkY2EuaA0KPiBAQCAt
NDYsNiArNDYsNyBAQCBzdHJ1Y3QgIHJ0NzIxX3NkY2FfcHJpdiB7DQo+ICAJYm9vbCBmdTFlX21p
eGVyX211dGVbNF07DQo+ICAJaW50IHdmX2lkOw0KPiAgCWludCBod192aWQ7DQo+ICsJaW50IGlt
cF9vZmY7DQo+ICB9Ow0KPiANCj4gIHN0cnVjdCBydDcyMV9zZGNhX2RtaWNfa2N0cmxfcHJpdiB7
DQo+IC0tDQo+IDIuNTYuMQ0KDQo=
