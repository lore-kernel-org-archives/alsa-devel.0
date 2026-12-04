Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3183606A322
	for <alsa-devel@archiver.kernel.org>; Fri,  4 Dec 2026 02:50:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=K2kf0r6a
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id 01F106032C;
	Fri,  4 Dec 2026 03:50:25 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz 01F106032C
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1796352635;
	bh=AxaqIsRYVlkKu5WftrxrQM8brqnyviJws2pVQtbOtiM=;
	h=From:To:In-Reply-To:References:Subject:Date:List-Id:List-Archive:
	 List-Help:List-Owner:List-Post:List-Subscribe:List-Unsubscribe:
	 From;
	b=K2kf0r6aRYev9KWdMGvucVZ0zhlTmc9nyt2dvFzLTSAj6bJ1iH37uF5IaK/3Pndgv
	 z3dUPq26zAI4fZZcLaWYuTx8YsFEsrdO61AxCnbZM5IRZOXTG5Ma9C4p3ETuwEWecn
	 GqjkpQTd/Vd8kLJPd62XliJLk1vFA3TN6RgxlvYA=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id ADF6CF805F4; Fri,  4 Dec 2026 03:49:59 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id 015A3F805A0;
	Fri,  4 Dec 2026 03:49:59 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 03E67F80580; Fri,  4 Dec 2026 03:49:52 +0100 (CET)
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Spam-Level: 
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
Authentication-Results: alsa1.perex.cz; arc=none smtp.remote-ip=45.14.194.44
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1796352590;
	b=oKixLGxQFv9f43H5AHo5nD/7G3Bz7yAgGs/d4nfkbsTS9zdZ7pZv4FI7shlEzXVC65DN
	 CHFU2Ca0lgqUlyl3ixPb+uP4qTfEdJ/zgAgviiqychvbU4/9Wxfn8ysg+InEBX75jhIZP
	 H4N5Mtbib1en7EylY8N61XSuxpl9xKyLKxOioA6SnFggy86xJC21xRCZLTG2oWeLAHsq8
	 kav8xiu1Gtmo5rR9X7ckHDgBxelV3DwCx9G2bCpHScRNgbOXpIi/RG7BvhzHbSeI/sjON
	 IHiGbG2KHBcP+7w9nYOXuW7CTBb1fXExEZoRFgHbDfoMCb/CstKfNkY+juizksBxJvw==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1796352590;
	h=MIME-Version:From:To:Message-Id:Subject;
	bh=AxaqIsRYVlkKu5WftrxrQM8brqnyviJws2pVQtbOtiM=;
	b=iAy2EnkVG5LQ6XSTRkPpH0E1K9gOkaI+Gb5pyp2deWZS3GdcuW4ntGynnocE7GLSxW04
	 z0gdEZs5pcbOgPJ0ni+rxahleZqMy61Usu775EhGPFoLyOa2o43iTqXFILoeL2CxApnri
	 Oo3IfU5WO4YQRrxhmTFcuPJhHpypO6Vy2wmnFpCHYf8Crlu1dVWcz/eKpblup7TssJ027
	 Senx21eSM43VK8GUQKmvUGFhXJaz9erXX8hB/bndlUFCydpgaXfdE+LvxgxqlGCwZppWz
	 ynk6hekXsTj09U5JL9PeSJWdXSsrpTXs9ha2nayiK3hfoCFZBPsmV7ij9GEnJZ1xrfg==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	arc=none smtp.remote-ip=45.14.194.44
Received: from webhooks-bot.alsa-project.org (vmi2259423.contaboserver.net
 [45.14.194.44])
	by alsa1.perex.cz (Postfix) with ESMTP id A9F16F8012A
	for <alsa-devel@alsa-project.org>; Fri,  4 Dec 2026 03:49:49 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz A9F16F8012A
Content-Type: text/plain; charset="utf-8"
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: base64
From: GitHub pull_request - opened <github@alsa-project.org>
To: alsa-devel@alsa-project.org
Message-Id: <18eded2985a47f00-webhooks-bot@alsa-project.org>
In-Reply-To: <alsa-project/alsa-ucm-conf/pr/942@alsa-project.org>
References: <alsa-project/alsa-ucm-conf/pr/942@alsa-project.org>
Subject: ucm2: codecs/wcd939x: disable headphone companders
Date: Fri,  4 Dec 2026 03:49:52 +0100 (CET)
Message-ID-Hash: TWJP3GYF7TSCTA64AAWEJU5RROXMLRW3
X-Message-ID-Hash: TWJP3GYF7TSCTA64AAWEJU5RROXMLRW3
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
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/TWJP3GYF7TSCTA64AAWEJU5RROXMLRW3/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>

YWxzYS1wcm9qZWN0L2Fsc2EtdWNtLWNvbmYgcHVsbCByZXF1ZXN0ICM5NDIgd2FzIG9wZW5lZCBm
cm9tIHRyYW5zZW50aWVudDoKCk9uIFdDRDkzOXggKHRlc3RlZCBvbiBXQ0Q5Mzk1IC8gU004NzUw
IG9uIGFuIEFZTiBPZGluIDMpLCBsZWF2aW5nIGBIUEhMX0NPTVAgU3dpdGNoYCBhbmQgYEhQSFJf
Q09NUCBTd2l0Y2hgIGVuYWJsZWQgb3ZlciB0aGUgbWFpbmxpbmUgU291bmRXaXJlIHNpbXBsZSBk
YXRhLXBvcnQgcGF0aCAoYFNEV19EUE5fU0lNUExFYCwgd2l0aG91dCB2ZW5kb3IgYERQbl9PZmZz
ZXRDdHJsMiA9IDB4MGJgKSBtaXNyb3V0ZXMgdGhlIGxlZnQtY2hhbm5lbCBjb21wYW5kZXIgZ2Fp
biBwb3J0IGFuZCBhdHRlbnVhdGVzIGBIUEhMYCBieSAqKjEuOOKAkzMuMiBkQioqIHJlbGF0aXZl
IHRvIGBIUEhSYCBkZXBlbmRpbmcgb24gdm9sdW1lLgoKVGhpcyBzZXRzIGJvdGggYEhQSFJfQ09N
UCBTd2l0Y2hgIGFuZCBgSFBITF9DT01QIFN3aXRjaGAgdG8gYDBgIGluIGB1Y20yL2NvZGVjcy93
Y2Q5Mzl4L0hlYWRwaG9uZUVuYWJsZVNlcS5jb25mYCwgbWF0Y2hpbmcgYHVjbTIvY29kZWNzL3dj
ZDkzOHgvSGVhZHBob25lRW5hYmxlU2VxLmNvbmZgIChhbmQgcHJvdmlkaW5nIGhhcmR3YXJlIHRl
c3QgY29uZmlybWF0aW9uIGZvciBgd2NkOTM5eGAgbm90ZWQgaW4gIzU5NSAvICM2NzApLgoKIyMj
IEhhcmR3YXJlIHRlc3RpbmcgKFdDRDkzOTUgLyBTTTg3NTAsIEFZTiBPZGluIDMpCkFuYWxvZyBs
b29wYmFjayAxIGtIeiBzdGVyZW8gUk1TIG1lYXN1cmVtZW50cyBvbiB0aGUgMy41IG1tIGhlYWRw
aG9uZSBqYWNrOgotICoqQmVmb3JlIChgSFBIKl9DT01QIFN3aXRjaCA9IDFgKToqKiBMIGNoYW5u
ZWwgMS444oCTMy4yIGRCIHF1aWV0ZXIgdGhhbiBSIGNoYW5uZWwgYWNyb3NzIHZvbHVtZSBzdGVw
cy4KLSAqKkFmdGVyIChgSFBIKl9DT01QIFN3aXRjaCA9IDBgKToqKiBMIGFuZCBSIGNoYW5uZWxz
IG1hdGNoIHdpdGhpbiAqKjwgMC4xIGRCKiogYWNyb3NzIDI1JSwgNTAlLCA3NSUsIGFuZCAxMDAl
IHZvbHVtZSB3aXRoIGNsZWFuIG91dHB1dC4KClJlcXVlc3QgVVJMICAgOiBodHRwczovL2dpdGh1
Yi5jb20vYWxzYS1wcm9qZWN0L2Fsc2EtdWNtLWNvbmYvcHVsbC85NDIKUGF0Y2ggVVJMICAgICA6
IGh0dHBzOi8vZ2l0aHViLmNvbS9hbHNhLXByb2plY3QvYWxzYS11Y20tY29uZi9wdWxsLzk0Mi5w
YXRjaApSZXBvc2l0b3J5IFVSTDogaHR0cHM6Ly9naXRodWIuY29tL2Fsc2EtcHJvamVjdC9hbHNh
LXVjbS1jb25mCg==
