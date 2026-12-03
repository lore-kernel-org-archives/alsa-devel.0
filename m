Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E005D606A32D
	for <alsa-devel@archiver.kernel.org>; Thu,  3 Dec 2026 19:18:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=aeXQRU4C
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id 77A506031A;
	Thu,  3 Dec 2026 20:18:29 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz 77A506031A
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1796325519;
	bh=Hv7E6e61wXf1HiZ8Lvrvp/fsPQ/5b6zHMsLOEBZ3mZ4=;
	h=From:To:In-Reply-To:References:Subject:Date:List-Id:List-Archive:
	 List-Help:List-Owner:List-Post:List-Subscribe:List-Unsubscribe:
	 From;
	b=aeXQRU4CYIhPqD+lD3fdfd4BkwX7RVjCx8inktvsrZ/gAlxrSZ/GPbYdpBdE+2oe/
	 1pz2SUArKcks7bRIgEe8Z6TqRoMo7XGAak3ZdCC/HifRUa/ihuzeh08THyA8RDKMvf
	 V4ApewDwv9SQf+XxtammVnZ7G+zZEvcBzo2vJMkE=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id DB7DBF805F9; Thu,  3 Dec 2026 20:18:07 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id 41C62F805F5;
	Thu,  3 Dec 2026 20:18:07 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 60598F80552; Thu,  3 Dec 2026 20:18:00 +0100 (CET)
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Spam-Level: 
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
Authentication-Results: alsa1.perex.cz; arc=none smtp.remote-ip=45.14.194.44
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1796325475;
	b=afo6YlJIMbcNtLfojYwoRsTIVzBuE3pxRH2uys05chBQ/S/Ak1MatgwMILFCYKuu+Eoj
	 kbpj0XO7Bs7cSCCTPCWqylbgzLRdQXf85+Zt+kN/TM8hgl2qlN64F654LWa1G/nQyG0Br
	 qh+gvos073JypoiLoQAjS9jZOqkZAHdE5K0MeF0XY1xqjID/tVxFljfqoau6qF86+FQPu
	 kEgzwQjQimbu1t5djs82NfY/vS4pKNVnF2gUTp6ttDdiju+FkHROx1ZhNP0Tp9L4eXljp
	 I+lfQTBv/2T/4o0I6HlYV9WwvM1Mjh5USYxnnqOY3n911CDEhU5JJtWd8qbVH/boolw==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1796325475;
	h=MIME-Version:From:To:Message-Id:Subject;
	bh=Hv7E6e61wXf1HiZ8Lvrvp/fsPQ/5b6zHMsLOEBZ3mZ4=;
	b=aRCOy+vINTSqm2AivkXcfd8BRpKXz30nLnru99bNbKr/SBrpobACygtLzljeQtXsFIgI
	 ZdCuidBGWrnvuK6vTtCSPeYWya7mdKAii8uq/25MwkJYW+2YJOPXGIBE9HXRGsfamE3hZ
	 lQOc9p9LR43ymzxl9YHE7oB3VgY40KQN2sAK37Gvut47krT/KEwpOHFx/VmTU6m5gKX23
	 cwCTZBOZDfLXqNVGFP775HqQqwkSb56TxmNPrz/VEmnEmzxglzMbhcCyQdbglmBWEz+Av
	 a0hUk8Ow1qvNzrUdPUza7+NtYWoLo8d+uzvojRAqMoLYkRtduLXnreiSYxw4wgiwWgw==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	arc=none smtp.remote-ip=45.14.194.44
Received: from webhooks-bot.alsa-project.org (vmi2259423.contaboserver.net
 [45.14.194.44])
	by alsa1.perex.cz (Postfix) with ESMTP id AFFCAF80217
	for <alsa-devel@alsa-project.org>; Thu,  3 Dec 2026 20:17:54 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz AFFCAF80217
Content-Type: text/plain; charset="utf-8"
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: base64
From: GitHub pull_request - opened <github@alsa-project.org>
To: alsa-devel@alsa-project.org
Message-Id: <18edd4803c7f0c00-webhooks-bot@alsa-project.org>
In-Reply-To: <alsa-project/alsa-ucm-conf/pr/939@alsa-project.org>
References: <alsa-project/alsa-ucm-conf/pr/939@alsa-project.org>
Subject: ucm2: Qualcomm: x1e80100: Add HP OmniBook 5 (14-he0xxx) HiFi
 configuration
Date: Thu,  3 Dec 2026 20:18:00 +0100 (CET)
Message-ID-Hash: NUU63HUQ2URQEQ6G57XTU3VJVBWCBLXB
X-Message-ID-Hash: NUU63HUQ2URQEQ6G57XTU3VJVBWCBLXB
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
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/NUU63HUQ2URQEQ6G57XTU3VJVBWCBLXB/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>

YWxzYS1wcm9qZWN0L2Fsc2EtdWNtLWNvbmYgcHVsbCByZXF1ZXN0ICM5Mzkgd2FzIG9wZW5lZCBm
cm9tIEN5YmVyWmVuU2VjOgoKQWRkIGEgZGVkaWNhdGVkIFVDTTIgY29uZmlndXJhdGlvbiBmb3Ig
dGhlIEhQIE9tbmlCb29rIDUgKGBYMVA0MjEwMC1IUC1PTU5JQk9PSy01YCwgU25hcGRyYWdvbiBY
IFBsdXMgYFgxUC00Mi0xMDBgLCBib2FyZCBgOEUzM2ApOgoKLSAqKkhhcmR3YXJlIGxheW91dDoq
KiAyw5cgV1NBODg0eCBpbnRlcm5hbCBzcGVha2VycyAoYGh3OjAsMWApLCBXQ0Q5Mzg1IGhlYWRz
ZXQgcGxheWJhY2sgKGBodzowLDBgLCBgSGVhZHBob25lIEphY2tgKSBhbmQgaGVhZHNldCBtaWNy
b3Bob25lIChgaHc6MCwyYCwgYE1pYyBKYWNrYCksIDLDlyBWQSBETUlDMC9ETUlDMSBpbnRlcm5h
bCBtaWNyb3Bob25lcyAoYGh3OjAsM2ApLCBhbmQgMsOXIFVTQi1DIERpc3BsYXlQb3J0IGF1ZGlv
IG91dHB1dHMgKGBIRE1JMGAgLyBgRFAwIEphY2tgLCBgSERNSTFgIC8gYERQMSBKYWNrYCBvbiBg
aHc6MCwwYCkuCi0gKipXaHkgbm90IGBMRU5PVk8tVDE0cy5jb25mYDoqKgogIDEuIFRoZSBPbW5p
Qm9vayA1IGhhcyBvbmx5IHR3byBEaXNwbGF5UG9ydCBhdWRpbyBvdXRwdXRzIChgRFAwIEphY2tg
LCBgRFAxIEphY2tgKSBhbmQgbm8gYERQMiBKYWNrYCwgc28gbGlzdGluZyBgSERNSTJgIGluIGBD
b25mbGljdGluZ0RldmljZWAgKGFzIGBUMTRzLUhpRmkuY29uZmAgZG9lcykgY2FuIGludGVyZmVy
ZSB3aXRoIGhlYWRwaG9uZS9EaXNwbGF5UG9ydCBzd2l0Y2hpbmcgd2hlbiBgRFAyIEphY2tgIGlz
IGFic2VudC4KICAyLiBUaGUgT21uaUJvb2sgNSBETUkgc3RyaW5nIChgSFAtMTAzQ181MzM1S1Yg
SFAgT21uaUJvb2sgNS04RTMzYCkgdXNlcyBjYXBpdGFsIGBCYCAoYE9tbmlCb29rYCkgcmF0aGVy
IHRoYW4gYE9tbmlib29rYC4KICAzLiBUaGUgT21uaUJvb2sgNSBkb2VzIG5vdCB1c2UgdGhlIFRo
aW5rUGFkIGBNaWMgTEVEIENhcHR1cmUgU3dpdGNoYCBtaXhlciBjb250cm9sLgoKIyMjIFRlc3Rp
bmcgJiBgYWxzYS1pbmZvLnNoYAoKLSBWZXJpZmllZCBvbiBiYXJlLW1ldGFsIEhQIE9tbmlCb29r
IDUgTGFwdG9wIDE0LWhlMHh4eCAoYm9hcmQgYDhFMzNgLCBCSU9TIGBGLjA3YCkgcnVubmluZyBM
aW51eCBgNy4zLjZgIChPbWFyY2h5IGA3LjMuNi0yOC1vbWFyY2h5YCB3aXRoIG91dC1vZi10cmVl
IGB4MXA0MjEwMC1ocC1vbW5pYm9vay01LmR0c2AgKyBEaXNwbGF5UG9ydCBEQUkgbGlua3MsIHNl
ZSBodHRwczovL2dpdGh1Yi5jb20vb21hY29tL29tYXJjaHktcGtncy9wdWxsLzQ1MzgpOgogIC0g
SW50ZXJuYWwgc3BlYWtlcnMgKGxlZnQgJiByaWdodCksIGludGVybmFsIG1pY3JvcGhvbmVzLCB3
aXJlZCBoZWFkc2V0IHBsYXliYWNrICYgamFjayBkZXRlY3Rpb24sIGFuZCBVU0ItQyBEaXNwbGF5
UG9ydCAwIGF1ZGlvIHBsYXliYWNrIChgRFAwIEphY2tgKSBhbGwgd29yayBjbGVhbmx5IHVuZGVy
IFBpcGVXaXJlL1dpcmVQbHVtYmVyLgotICoqYGFsc2EtaW5mby5zaCAtLW5vLXVwbG9hZGAgb3V0
cHV0IChmb3IgYHVjbS12YWxpZGF0b3JgKToqKiBodHRwczovL2dpc3QuZ2l0aHViLmNvbS9DeWJl
clplblNlYy85NzI1YjA1YzQ2YWQwZWM5NTA4ZmQ1YThjOGUwZTg1MgoKUmVxdWVzdCBVUkwgICA6
IGh0dHBzOi8vZ2l0aHViLmNvbS9hbHNhLXByb2plY3QvYWxzYS11Y20tY29uZi9wdWxsLzkzOQpQ
YXRjaCBVUkwgICAgIDogaHR0cHM6Ly9naXRodWIuY29tL2Fsc2EtcHJvamVjdC9hbHNhLXVjbS1j
b25mL3B1bGwvOTM5LnBhdGNoClJlcG9zaXRvcnkgVVJMOiBodHRwczovL2dpdGh1Yi5jb20vYWxz
YS1wcm9qZWN0L2Fsc2EtdWNtLWNvbmYK
