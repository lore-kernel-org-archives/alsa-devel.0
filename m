Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BDCFE606A31A
	for <alsa-devel@archiver.kernel.org>; Thu, 24 Dec 2026 04:49:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=SYwIw/XD
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id 3BB8F601F9;
	Thu, 24 Dec 2026 05:49:04 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz 3BB8F601F9
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1798087754;
	bh=0jGbFbqiMNb9curgoI+7dQ/51+VjLNyaj/5/5KuzkUw=;
	h=From:To:In-Reply-To:References:Subject:Date:List-Id:List-Archive:
	 List-Help:List-Owner:List-Post:List-Subscribe:List-Unsubscribe:
	 From;
	b=SYwIw/XDZv0zWyiSctTS2SxWgxessWe5qt3d/+EIypMHa6aKwPoTlX0VvhByT3EAB
	 3mzRz0RFMKyrvnL2ayb3bxCJy5zd9ltcuBeDBitAD/8jO089QgtwD2dn8veYm+1OAl
	 oYVZcg7ndwiKBApTsEL5WmZR9D1ecxYKLNFOVGko=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id EC6BEF80600; Thu, 24 Dec 2026 05:48:40 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id 97A3EF805F2;
	Thu, 24 Dec 2026 05:48:40 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id A7711F8055B; Thu, 24 Dec 2026 05:48:34 +0100 (CET)
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Spam-Level: 
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
Authentication-Results: alsa1.perex.cz; arc=none smtp.remote-ip=45.14.194.44
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1798087714;
	b=mT3vwIqA/0ySu8Ytjl0XNpoqZunbYGThZEp8ttAibD/HwzzPJTwhh2Q5zcKzFPnlC2OQ
	 ycYNBSch8HjjBPcB9+EKNgWUjj4wVYb9Vj6zVXIILei0xhYI2TvUAYSGRjxhiIUzY1YUN
	 UwZWBx9Po0xZy094lSYw9I/SuiZ9gtZEu7o2krzDSPv39spAb34vvQyem+QUrDCaK/hqW
	 WHGoUhoGRA1aveiUtuJZ5/8HFVhQpMGJUL5w4KnH/SX2YNKwLBOIahNRAOAN9AD3PSNGS
	 L+FmO5D0ke284FgSZENwbisemVDO+YBpFTVQWVLn+0d/WCwL2M78/cu/MXpCs/ePN9w==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1798087714;
	h=MIME-Version:From:To:Message-Id:Subject;
	bh=0jGbFbqiMNb9curgoI+7dQ/51+VjLNyaj/5/5KuzkUw=;
	b=L6Ahh43zHc1jxgvWP/6K1sYkiSfHvwlcWRHhiDCOI5NmboMIRYdmrUmhcYz+1AY1elI2
	 ovQAq5D2HqfyjOAjOLH6fLtlXWBqhxDDp4B8M6c5vKcDLa1ADJtk5XnLwzby6ZLg8/24R
	 HA8NdozXrs4jZsUYNWkHu8X53fEAn0yicwaQAE/9gsAEKeGq01340FHzs6Alv1uSTpTUg
	 5GIpGrpzdWe6KswUc+IaNNMmuhBjdb78fTM0ZsJ6ewPiUz4DfC9ia9aUEHKQTDJQXFF7B
	 XOg928X7PYqPa3QGimaxnihlK1Pw02AtFkjHzaURf7XTbeiHBlspvF+fB1iZaUx6zCg==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	arc=none smtp.remote-ip=45.14.194.44
Received: from webhooks-bot.alsa-project.org (vmi2259423.contaboserver.net
 [45.14.194.44])
	by alsa1.perex.cz (Postfix) with ESMTP id E4BBDF80185
	for <alsa-devel@alsa-project.org>; Thu, 24 Dec 2026 05:48:32 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz E4BBDF80185
Content-Type: text/plain; charset="utf-8"
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: base64
From: GitHub pull_request - opened <github@alsa-project.org>
To: alsa-devel@alsa-project.org
Message-Id: <18f4173f66c34200-webhooks-bot@alsa-project.org>
In-Reply-To: <alsa-project/alsa-ucm-conf/pr/973@alsa-project.org>
References: <alsa-project/alsa-ucm-conf/pr/973@alsa-project.org>
Subject: ucm2: Qualcomm: x1e80100: fix IdeaPad 5 2-in-1 (83GH) internal
 microphones
Date: Thu, 24 Dec 2026 05:48:34 +0100 (CET)
Message-ID-Hash: DES2HPD4HA43RXEYEYFSFHF2ZVZBXBGA
X-Message-ID-Hash: DES2HPD4HA43RXEYEYFSFHF2ZVZBXBGA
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
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/DES2HPD4HA43RXEYEYFSFHF2ZVZBXBGA/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>

YWxzYS1wcm9qZWN0L2Fsc2EtdWNtLWNvbmYgcHVsbCByZXF1ZXN0ICM5NzMgd2FzIG9wZW5lZCBm
cm9tIHZlbm9tZWdhOgoKIyMgU3VtbWFyeQoKVGhlIExlbm92byBJZGVhUGFkIDUgMi1pbi0xIDE0
UThYOSAoODNHSCkgdXNlcyB0aGUgVDE0cyBIaUZpIHByb2ZpbGUsIGJ1dCBpdHMgaW50ZXJuYWwg
bWljcm9waG9uZSBhcnJheSBpcyBjb25uZWN0ZWQgdG8gVkEgRE1JQzIvMyByYXRoZXIgdGhhbiBE
TUlDMC8xLiBUaGUgZXhpc3RpbmcgYE1pY2AgZGV2aWNlIHRoZXJlZm9yZSBlbmFibGVzIHRoZSB3
cm9uZyBwYWlyLgoKQWRkIGEgYENhcmRMb25nTmFtZWAgY29uZGl0aW9uIGZvciBgLTgzR0gtYCB0
aGF0IHNlbGVjdHMgRE1JQzIgYW5kIERNSUMzIGluIHRoZSBWQSBERUMwL0RFQzEgY2FwdHVyZSBw
YXRocy4gT3RoZXIgbW9kZWxzIHJldGFpbiB0aGUgb3JpZ2luYWwgRE1JQzAvRE1JQzEgaW5jbHVk
ZSBzZXF1ZW5jZSBhbmQgaXRzIG9yZGVyaW5nLgoKIyMgSGFyZHdhcmUgYW5kIHZhbGlkYXRpb24K
ClRlc3RlZCBvbiBhIExlbm92byBJZGVhUGFkIDUgMi1pbi0xIDE0UThYOSAoODNHSCksIGtlcm5l
bCBgNy4zLjYtNDctb21hcmNoeWAsIEFMU0EgYDEuMi4xNmAuCgotIGBhbHNhLWluZm8uc2ggLS1u
by11cGxvYWRgIGlkZW50aWZpZWQgdGhlIGRldmljZSBhcyBgODNHSGAgLyBgTE5WTkIxNjEyMTZg
IGFuZCB0aGUgY2FyZCBhcyBgTEVOT1ZPLTgzR0gtSWRlYVBhZDUyX2luXzExNFE4WDktTE5WTkIx
NjEyMTZgLiBSZWxldmFudCBvdXRwdXQ6CgogIGBgYHRleHQKICBQcm9kdWN0IE5hbWU6ICAgICAg
ODNHSAogIFByb2R1Y3QgVmVyc2lvbjogICBJZGVhUGFkIDUgMi1pbi0xIDE0UThYOQogIEJvYXJk
IE5hbWU6ICAgICAgICBMTlZOQjE2MTIxNgoKICAgMCBbWDFFODAxMDBMRU5PVk9JXTogeDFlODAx
MDAgLSBYMUU4MDEwMC1MRU5PVk8tSWRlYXBhZC01CiAgICAgICAgICAgICAgICAgICAgICAgIExF
Tk9WTy04M0dILUlkZWFQYWQ1Ml9pbl8xMTRROFg5LUxOVk5CMTYxMjE2CgogIFNpbXBsZSBtaXhl
ciBjb250cm9sICdWQSBETUlDIE1VWDAnLDAKICAgIEl0ZW0wOiAnRE1JQzInCiAgU2ltcGxlIG1p
eGVyIGNvbnRyb2wgJ1ZBIERNSUMgTVVYMScsMAogICAgSXRlbTA6ICdETUlDMycKICBgYGAKCi0g
YGFsc2F1Y20gLWMgMCBkdW1wIHRleHRgIGFjY2VwdHMgdGhlIG1vZGlmaWVkIFVDTSB0cmVlLgot
IEVuYWJsaW5nIGBIaUZpYCDihpIgYE1pY2Agd2l0aCB0aGUgbW9kaWZpZWQgdHJlZSBzZXRzIGBW
QSBETUlDIE1VWDA9RE1JQzJgIGFuZCBgVkEgRE1JQyBNVVgxPURNSUMzYC4KLSBBIGZvcmNlZCBm
YWxzZS1jb25kaXRpb24gcnVuIHJldGFpbmVkIHRoZSBvcmlnaW5hbCBgRE1JQzBgL2BETUlDMWAg
cm91dGluZy4KLSBXaXRoIHRoZSBjb3JyZXNwb25kaW5nIERUQiBmaXgsIGEgNDgga0h6IHN0ZXJl
byBjYXB0dXJlIGNvbnRhaW5lZCA0OCwwMDAgZnJhbWVzIG9mIG5vbi16ZXJvIGF1ZGlvIHNhbXBs
ZXMuCi0gYGFsc2EtdGVzdHMvcHl0aG9uL3VjbS12YWxpZGF0b3IyL3VjbS5weSBjb25maWdzIC0t
bGV2ZWw9MGAgcGFzc2VzIGZvciB0aGUgbW9kaWZpZWQgYHVjbTJgIHRyZWUuCgpSZXF1ZXN0IFVS
TCAgIDogaHR0cHM6Ly9naXRodWIuY29tL2Fsc2EtcHJvamVjdC9hbHNhLXVjbS1jb25mL3B1bGwv
OTczClBhdGNoIFVSTCAgICAgOiBodHRwczovL2dpdGh1Yi5jb20vYWxzYS1wcm9qZWN0L2Fsc2Et
dWNtLWNvbmYvcHVsbC85NzMucGF0Y2gKUmVwb3NpdG9yeSBVUkw6IGh0dHBzOi8vZ2l0aHViLmNv
bS9hbHNhLXByb2plY3QvYWxzYS11Y20tY29uZgo=
