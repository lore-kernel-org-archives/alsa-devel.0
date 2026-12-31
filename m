Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3340D606A68D
	for <alsa-devel@archiver.kernel.org>; Thu, 31 Dec 2026 08:14:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=QNzFSoSh;
	dkim=pass (2048-bit key) header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=LkCODv1K
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id B8DCE6020B;
	Thu, 31 Dec 2026 09:14:16 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz B8DCE6020B
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1798704861;
	bh=/GCDfU58Aa+nWDu2KtMH1snNwVtghXzy/yfCyK/cFas=;
	h=From:To:CC:Subject:Date:References:In-Reply-To:List-Id:
	 List-Archive:List-Help:List-Owner:List-Post:List-Subscribe:
	 List-Unsubscribe:From;
	b=QNzFSoSh5lTTobDFw7J0OHctikhxkMeFe0GSMCk7rbBDnj8NxFvp7Jjlw4czDG5Iy
	 vaqmkf1r+lYcHgCQCxBcibaiRPWY4ooNRIDNp8tWi34BjY4lsCrkepTW6S80Af7cMx
	 +z7hL3HGF6HhGuVZo/Gic7VxEzWV1g4c5AD9FFU8=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 22EB0F80605; Thu, 31 Dec 2026 09:13:52 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id E72ECF80600;
	Thu, 31 Dec 2026 09:13:51 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 84435F8053D; Thu, 31 Dec 2026 09:13:46 +0100 (CET)
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Spam-Level: 
X-Spam-Status: No, score=-6.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
Authentication-Results: alsa1.perex.cz; arc=none smtp.remote-ip=211.75.126.72
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1798704825;
	b=m+aUjnsGbqQdodI9YyY0Amy9RYhfkymgEqiNhIO/F+eaGTxpmQy9PVRQ5rc4f44EkJEx
	 N37GsjAQlMuznTBw5wVuzxxqPO0NfaEfIV8BKX6npp60i6+5XhixsejCMCeaOXE+GSq1P
	 YAtyOxalycklcl9Y/4DGf61LGGyF+tc1zIecvEZigqm5Wgw7VL1sJPaE/VV9JmlXACcUg
	 gwPIhvsdGO9XbaYiwiI+K0VZjRCUA2IHxAS5ab46+AtM2Bq5GPeUit/dMVDqj7DwshGHd
	 QizfyfeVhxczU7tGAzrltsEi3sZeC/Pxym52YI7DzC2OwyWPZCY42506uicZweWNmjw==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1798704825;
	h=DKIM-Signature:From:To:Subject:Date:Message-ID:MIME-Version;
	bh=/GCDfU58Aa+nWDu2KtMH1snNwVtghXzy/yfCyK/cFas=;
	b=LHddTlPIIGIRPZVhPVIA6xW8Iez57F0ONCrSJBHuXhLIAB6/+UwyNlZDg/TcMFDhV+9w
	 SWvupj1j323qPjxTTLR+KiO+Jf0tr5gXFuD+MY8U568qVU0a2AaSqVVptUUwldKkptzW7
	 YGAZhi5qSD7mGplXJw5IHAHu8gVp5nvKjetoSqmeEbTuNdgefu4MHIWOcCddIMh9jH3bB
	 +wWd7spOvhn3+6Jkm6MVM66O/lKbrMr2dsl5kWRQiuhXcOYjx10Kg85A0aePxDR5EAiJa
	 qf1gctrUWEiCql0ZR6juqS095olWbLwQVQD2I33fIn0rc7mMy+d+4QXKPaM2Z+EvBsQ==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	dkim=pass header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256
 header.s=dkim header.b=LkCODv1K;
	arc=none smtp.remote-ip=211.75.126.72
Received: from rtits2.realtek.com.tw (rtits2.realtek.com [211.75.126.72])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest
 SHA256)
	(No client certificate requested)
	by alsa1.perex.cz (Postfix) with ESMTPS id 1C41BF8049C
	for <alsa-devel@alsa-project.org>; Thu, 31 Dec 2026 09:13:42 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz 1C41BF8049C
Authentication-Results: alsa1.perex.cz;
	dkim=pass (2048-bit key,
 unprotected) header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256
 header.s=dkim header.b=LkCODv1K
X-SpamFilter-By: ArmorX SpamTrap 5.80 with qID 6BV8DYIk8669051,
 This message is accepted by code: ctloc85258
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=realtek.com; s=dkim;
	t=1798704815; bh=S12iqe83Fi6MqxPNrcetz1aCweVLRD3nyJaMuqZKqEE=;
	h=From:To:CC:Subject:Date:Message-ID:References:In-Reply-To:
	 Content-Type:MIME-Version;
	b=LkCODv1KfV3VuXLd1BgJPByoosXjWBoytmX9RZTKfnPcxLLkAcrEkKD2AbHQUpwQP
	 B1XYh/ICVGuGqMtxVxVZnrY4V5LIKM1yJodi5pNSE78+RuMGTKHejm0jVbXHl0Do4r
	 E+2VApAyfp0AnUTeAim+cU+M+dImQJjhPZ2QP/AP4HAZo4qTnl0vGwec1vAdk+L7Uh
	 hf67jc+d+qNk84qYFY4Pvoi8HMh4EbCMlD54AVTH1Px2GptjTNuRvWCiHPtao4K7CI
	 WdEyuYhUEbRCYM0wuGRhTBh2AR/zd0PxgzmnrGg97eM6+uFGdSnHbKxvO4YHg0GPXu
	 WuUJczRsyfi+g==
Received: from mail.realtek.com (rtkexhmbs03.realtek.com.tw[10.21.1.53])
	by rtits2.realtek.com.tw (8.15.2/3.29/5.94) with ESMTPS id 6BV8DYIk8669051
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Thu, 31 Dec 2026 16:13:34 +0800
Received: from RTKEXHMBS06.realtek.com.tw (10.21.1.56) by
 RTKEXHMBS03.realtek.com.tw (10.21.1.53) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Thu, 31 Dec 2026 16:13:35 +0800
Received: from RTKEXHMBS06.realtek.com.tw ([fe80::e1b8:2185:22f1:b5e3]) by
 RTKEXHMBS06.realtek.com.tw ([fe80::e1b8:2185:22f1:b5e3%10]) with mapi id
 15.02.2562.058; Thu, 31 Dec 2026 16:13:35 +0800
From: Kailang <kailang@realtek.com>
To: "Takashi Iwai (tiwai@suse.de)" <tiwai@suse.de>
CC: " (alsa-devel@alsa-project.org)" <alsa-devel@alsa-project.org>,
	"linux-sound@vger.kernel.org" <linux-sound@vger.kernel.org>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
Subject: RE: Speaker no sound on  HP Pavilion platform
Thread-Topic: Speaker no sound on  HP Pavilion platform
Thread-Index: Ad2Y8fG6y4ooATeXQ5SygPoMrFowWQADKp/Q
Date: Thu, 31 Dec 2026 08:13:34 +0000
Message-ID: <6cfca154daa74bc3aef466cde3eaaa18@realtek.com>
References: <1d649bdcca8a44d592668e49299e098b@realtek.com>
In-Reply-To: <1d649bdcca8a44d592668e49299e098b@realtek.com>
Accept-Language: zh-TW, en-US
Content-Language: zh-TW
X-MS-Has-Attach: yes
Content-Type: multipart/mixed;
	boundary="_002_6cfca154daa74bc3aef466cde3eaaa18realtekcom_"
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-ID-Hash: XSY2DATVGPZH3E7P4TSA6EPCEWPXSD2V
X-Message-ID-Hash: XSY2DATVGPZH3E7P4TSA6EPCEWPXSD2V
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
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/XSY2DATVGPZH3E7P4TSA6EPCEWPXSD2V/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>

--_002_6cfca154daa74bc3aef466cde3eaaa18realtekcom_
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable

Attached new patch.

-----Original Message-----
From: Kailang=20
Sent: Thursday, December 31, 2026 2:44 PM
To: Takashi Iwai (tiwai@suse.de) <tiwai@suse.de>
Cc: (alsa-devel@alsa-project.org) <alsa-devel@alsa-project.org>; linux-soun=
d@vger.kernel.org; 'linux-kernel@vger.kernel.org' <linux-kernel@vger.kernel=
.org>
Subject: Speaker no sound on HP Pavilion platform

Hi Takashi,

HP Pavilion x360 14m-dh1xxx (103c:866e) codec:ALC295 HP Pavilion Power 15-c=
b0xx (103c:836b) codec:ALC295

Both platforms have the same issue: there is no sound from the speaker afte=
r booting up.
Take this patch will solve the issue.

BR,
Kailang


--_002_6cfca154daa74bc3aef466cde3eaaa18realtekcom_
Content-Type: application/octet-stream; name="0000-alc295-hp-spk-v2.patch"
Content-Description: 0000-alc295-hp-spk-v2.patch
Content-Disposition: attachment; filename="0000-alc295-hp-spk-v2.patch";
	size=1245; creation-date="Thu, 31 Dec 2026 08:12:15 GMT";
	modification-date="Thu, 31 Dec 2026 08:01:52 GMT"
Content-Transfer-Encoding: base64

RnJvbSA1ZjBkMTA5N2ExNmRkMDQ0ZWQwODQxNWQxMjI0MzlmYjIzNDcxMjIwIE1vbiBTZXAgMTcg
MDA6MDA6MDAgMjAwMQpGcm9tOiBLYWlsYW5nIFlhbmcgPGthaWxhbmdAcmVhbHRlay5jb20+CkRh
dGU6IFRodSwgMzEgRGVjIDIwMjYgMTU6NTY6MTIgKzA4MDAKU3ViamVjdDogW1BBVENIXSBBTFNB
OiBoZGEvcmVhbHRlayAtIFNwZWFrZXIgbm8gc291bmQgZm9yIEhQIFBhdmlsaW9uIHBsYXRmb3Jt
CgpIUCBQYXZpbGlvbiB4MzYwIDE0bS1kaDF4eHggKDEwM2M6ODY2ZSkgY29kZWM6QUxDMjk1CkhQ
IFBhdmlsaW9uIFBvd2VyIDE1LWNiMHh4ICgxMDNjOjgzNmIpIGNvZGVjOkFMQzI5NQpCb3RoIHBs
YXRmb3JtcyBoYXZlIHRoZSBzYW1lIGlzc3VlOiB0aGVyZSBpcyBubyBzb3VuZCBmcm9tIHRoZSBz
cGVha2VyIGFmdGVyIGJvb3RpbmcgdXAuClRha2UgdGhpcyBwYXRjaCB3aWxsIHNvbHZlIHRoZSBp
c3N1ZS4KVGhpcyBhcHBsaWVzIHRvIEFMQzIyNSwgQUxDMjk1LCBhbmQgQUxDMjk5IGNvZGVjcy4K
ClRlc3RlZC1ieTogRGF2aWQgRGlheiBGZXJuYW5kZXogPGRhdmlkaWF6ZnpAZ21haWwuY29tPgoJ
CUlicmFoaW0gVmF0YW5zZXZlciA8aWJyYWhpbXZhdGFuc2V2ZXJAZ21haWwuY29tPgpTaWduZWQt
b2ZmLWJ5OiBLYWlsYW5nIFlhbmcgPGthaWxhbmdAcmVhbHRlay5jb20+CgpkaWZmIC0tZ2l0IGEv
c291bmQvaGRhL2NvZGVjcy9yZWFsdGVrL2FsYzI2OS5jIGIvc291bmQvaGRhL2NvZGVjcy9yZWFs
dGVrL2FsYzI2OS5jCmluZGV4IDRjMGRhOThjZmU0Mi4uZDU2Y2E5YjMwMTMyIDEwMDY0NAotLS0g
YS9zb3VuZC9oZGEvY29kZWNzL3JlYWx0ZWsvYWxjMjY5LmMKKysrIGIvc291bmQvaGRhL2NvZGVj
cy9yZWFsdGVrL2FsYzI2OS5jCkBAIC02NTgsNiArNjU4LDggQEAgc3RhdGljIHZvaWQgYWxjMjI1
X2luaXQoc3RydWN0IGhkYV9jb2RlYyAqY29kZWMpCiAJCWFsY191cGRhdGVfY29lZl9pZHgoY29k
ZWMsIDB4NGEsIDMgPDwgMTAsIDApOwogCQlhbGNfdXBkYXRlX2NvZWZleF9pZHgoY29kZWMsIDB4
NTcsIDB4MDQsIDB4MDAwNywgMHg0KTsgLyogSGlnaHQgcG93ZXIgKi8KIAl9CisJaWYgKHNwZWMt
PmNvZGVjX3ZhcmlhbnQgPT0gQUxDMjY5X1RZUEVfQUxDMjI1KQorCQlhbGNfdXBkYXRlX2NvZWZf
aWR4KGNvZGVjLCAweDBkLCAzPDwyLCAwKTsgLyogc3BlYWtlciB1bm11dGUgKi8KIH0KIAogc3Rh
dGljIHZvaWQgYWxjMjI1X3NodXR1cChzdHJ1Y3QgaGRhX2NvZGVjICpjb2RlYykK

--_002_6cfca154daa74bc3aef466cde3eaaa18realtekcom_--
