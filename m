Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2848606A322
	for <alsa-devel@archiver.kernel.org>; Thu,  3 Dec 2026 22:30:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=h5aLRwY6
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id A66746032B;
	Thu,  3 Dec 2026 23:30:08 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz A66746032B
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1796337018;
	bh=yPsvljkImoK4r20s0ENl/LYoaxmcGJhgJLBgVWNaUe8=;
	h=From:To:In-Reply-To:References:Subject:Date:List-Id:List-Archive:
	 List-Help:List-Owner:List-Post:List-Subscribe:List-Unsubscribe:
	 From;
	b=h5aLRwY6d37fMsz9BF7rxTTiVAVnTIgSIkCBpNP68i2yvWTDb/fOGPV1EkOG75cKV
	 6ZsdtWZZSJl3NG79wLZ3qlBGGNYxW328M4TfLpqAzvoWGLPJwBvFePwQ1Jx2TqzuTj
	 5svTlAf9H6nwDCD/eabbzOXm6P2DRErymg2OvreQ=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 5D715F805F2; Thu,  3 Dec 2026 23:29:42 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id C4110F805FE;
	Thu,  3 Dec 2026 23:29:42 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id C158AF80552; Thu,  3 Dec 2026 23:29:37 +0100 (CET)
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Spam-Level: 
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
Authentication-Results: alsa1.perex.cz; arc=none smtp.remote-ip=45.14.194.44
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1796336976;
	b=GHz30RyHUgSkhZRbHsxuGeh0DcJDTKtVucOQq/ZdzUx7IN0TIDF9FDX/6VkPHzW1yumP
	 CfO9Z85Espa7yvgLsMh05NRGiRn/IunnU+T6Vu8mlZRRzz7BqJbZ0Je44Nmi/0Et9MqPB
	 84Pn5TRaeQ2KQcKpfXlWyMHo5eoHS2UHew0X11y+Gx0yljMa1onbgPZcSUCPrys2mIBTe
	 OLVl+thZPVUp0CCF9Bxj07wVpK4rtNMJqyzXMs0Nj2AYMcT/MA0o4yTzMb6QDoZFZaSEP
	 ba/kS4iYZ+DY+VXhHrJDmdGlOTU650Vg3gcfJFJbd+cX3GYViE/JPe2CAJwj43YKilg==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1796336976;
	h=MIME-Version:From:To:Message-Id:Subject;
	bh=yPsvljkImoK4r20s0ENl/LYoaxmcGJhgJLBgVWNaUe8=;
	b=CYEKviqzwdevwfwDJM9gaNLSFRW98g5QiJ8dwwwNKQkENlLSQZQEWAI5I6PMVCyeO3fT
	 krJjuHdXiI6AHzpFYIoLWUb6nkJPpBnV5m5sgf2AvbxD+Y+N8JKgYohMf+2tr7epmv0ZG
	 P2DH4S1tC7zXOhq7qodNt8//pgdcPzRaPy7+8VT1GKTnr+e7x5U2kRC0RFBWcMDRclwbS
	 Z1ijNjw82QCh8Vizi24BEskObA/ERn1eUflL4yt0HZqKi4QeR40Vu+YvaP3FNMAIB5F6M
	 gA2Ar0PkCpqim5MFAmc6TlW2Mxq+CfEk5O8UJkIfZnXpKc7cFO6XvJ/6J8baBbNe87w==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	arc=none smtp.remote-ip=45.14.194.44
Received: from webhooks-bot.alsa-project.org (vmi2259423.contaboserver.net
 [45.14.194.44])
	by alsa1.perex.cz (Postfix) with ESMTP id 9512CF80217
	for <alsa-devel@alsa-project.org>; Thu,  3 Dec 2026 23:29:34 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz 9512CF80217
Content-Type: text/plain; charset="utf-8"
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: base64
From: GitHub pull_request - edited <github@alsa-project.org>
To: alsa-devel@alsa-project.org
Message-Id: <18eddef60ae45d00-webhooks-bot@alsa-project.org>
In-Reply-To: <alsa-project/alsa-ucm-conf/pr/940@alsa-project.org>
References: <alsa-project/alsa-ucm-conf/pr/940@alsa-project.org>
Subject: codecs/hda/hdmi.conf: drop "Output" from the device description
Date: Thu,  3 Dec 2026 23:29:37 +0100 (CET)
Message-ID-Hash: VKPT2ONHX7LAFG2NEQX3LBXBOY2VABWA
X-Message-ID-Hash: VKPT2ONHX7LAFG2NEQX3LBXBOY2VABWA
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
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/VKPT2ONHX7LAFG2NEQX3LBXBOY2VABWA/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>

YWxzYS1wcm9qZWN0L2Fsc2EtdWNtLWNvbmYgcHVsbCByZXF1ZXN0ICM5NDAgd2FzIGVkaXRlZCBm
cm9tIGZlbGFndW5kOgoKSERBIEhETUkgZGV2aWNlcyBhcmUgYWx3YXlzIG91dHB1dHMuIFdpdGhv
dXQgVUNNLCB0aGVpciBwb3J0cyBhcmUgY2FsbGVkICJIRE1JIC8gRGlzcGxheVBvcnQiLCB3aXRo
IFVDTSwgaXQgaXMgIkhETUkgLyBEaXNwbGF5UG9ydCBPdXRwdXQiLiBUaGlzIHVuaWZpZXMgaXQg
dG8gdGhlIHNob3J0ZXIgdmVyc2lvbi4NCg0KU28gaW4gcHJhY3RpY2UsIGluc3RlYWQgb2YgdGhp
czoNCg0KPGltZyB3aWR0aD0iNDY4IiBoZWlnaHQ9IjUwNCIgYWx0PSJiZWZvcmUiIHNyYz0iaHR0
cHM6Ly9naXRodWIuY29tL3VzZXItYXR0YWNobWVudHMvYXNzZXRzLzBkNGQ1NDdmLTcwYzItNDk5
ZC1hMmUzLTgzMGJkODAxZGIyYyIgLz4NCg0Kd2UgZ2V0IHRoaXM6DQoNCjxpbWcgd2lkdGg9IjQ1
NyIgaGVpZ2h0PSI0OTMiIGFsdD0iYWZ0ZXIiIHNyYz0iaHR0cHM6Ly9naXRodWIuY29tL3VzZXIt
YXR0YWNobWVudHMvYXNzZXRzLzAyMmViZWExLThjNTktNDQxMi1iMzRjLTdkMjk1YzhiOWY3YSIg
Lz4NCg0KSSBhbSBub3Qgc3VyZSBpZiB0aGlzIHNob3VsZCBiZSBkb25lIGZvciBvdGhlciBjYXJk
cyBhcyB3ZWxsLCBidXQgSSB0aGluayBmb3IgSERNScKgaXQgZGVmaW5pdGVsbHkgbWFrZXMgc2Vu
c2UuCgpSZXF1ZXN0IFVSTCAgIDogaHR0cHM6Ly9naXRodWIuY29tL2Fsc2EtcHJvamVjdC9hbHNh
LXVjbS1jb25mL3B1bGwvOTQwClBhdGNoIFVSTCAgICAgOiBodHRwczovL2dpdGh1Yi5jb20vYWxz
YS1wcm9qZWN0L2Fsc2EtdWNtLWNvbmYvcHVsbC85NDAucGF0Y2gKUmVwb3NpdG9yeSBVUkw6IGh0
dHBzOi8vZ2l0aHViLmNvbS9hbHNhLXByb2plY3QvYWxzYS11Y20tY29uZgo=
