Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CFF49606A31A
	for <alsa-devel@archiver.kernel.org>; Fri, 11 Dec 2026 21:56:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=UCeagyZo
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id 093C660203;
	Fri, 11 Dec 2026 22:56:39 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz 093C660203
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1797026209;
	bh=GfecZjjPCfVpBFd/1o6nzznOAEvH5lS1ToQ95TFv/sM=;
	h=From:To:In-Reply-To:References:Subject:Date:List-Id:List-Archive:
	 List-Help:List-Owner:List-Post:List-Subscribe:List-Unsubscribe:
	 From;
	b=UCeagyZoVhp3b4RVA0zX7uNeTzkBuk9Q5qw0r1kT49U20TwB0qlpU75kEs8xs9VYv
	 qnD+8nTgVvTdxIqEdcd+Xc0mNFSVb+6jNt6fTVF75SnRTs42OKSZ8+cMnKuoTNH1A9
	 mkdEMZMxQAeTpUsZurBFvk7LD5U7zEkiC9bVzb50=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id E04E0F806C4; Fri, 11 Dec 2026 22:56:14 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id 9635EF806C7;
	Fri, 11 Dec 2026 22:56:14 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 9361CF80537; Fri, 11 Dec 2026 22:56:09 +0100 (CET)
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Spam-Level: 
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
Authentication-Results: alsa1.perex.cz; arc=none smtp.remote-ip=45.14.194.44
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1797026168;
	b=KRtlwloJrVUc8tW9bL9ZoN7j/ZnVU9QjL2hVPUTpE8hw0yYWT3s5vUoiBJLDKosrjcJK
	 LshdocPl5YpYfU2p2SyrJvdWUNAh7BvGr4r4IOhrVrB54lejvNXBdaXUPi2JtfRwPRVNo
	 58P6frmglR1pA0NFz1psak5j3VVKt0tFvF1yIXieqz5r0qGguWucGEAnULZ6joS3MiKP5
	 Xu5pOHPz7wumAhYqTFDPiNehTEpzAgelv3u+OMvmA0S2bdOMZRdG+YD1GX2HQQ1sT/3K/
	 /A/IMheY5j+OPFCCvRGZ2CBsXS+XdSXYSYDhsin8nCU12x1kE4YYGfDLC00MFsKAnmw==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1797026168;
	h=MIME-Version:From:To:Message-Id:Subject;
	bh=GfecZjjPCfVpBFd/1o6nzznOAEvH5lS1ToQ95TFv/sM=;
	b=WFvy8VLBSjkLz1sYShake9C9pBmum5+x5rag+3oRE70g3z2skdRIw8Z1xdyxJfZ9Ztz/
	 BdprOFWJdjeZTfqQ8Rx20ahTaD19xPuYR596u3MSzMIckLblR24qht3ei7qSoIM7kVSIY
	 Ca+p+ZYyEut7YgjseKQ1EEcdhaDKbQKJGFVEC62NROS9xUXascntm9h1PNvIuMDDQKUqH
	 GSmSDpwsN4eEtXMn+d+W7WRWiIuoK5avpk7NIQyfaaWxpCremXWh46hC/QrX7dRoIyFD+
	 YnmzYCdaLvkv68Kcqa+nhDbfWIIYJTeoecC/TAYwL8YxAenZV8sJR/ALrnMfQKzekTA==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	arc=none smtp.remote-ip=45.14.194.44
Received: from webhooks-bot.alsa-project.org (vmi2259423.contaboserver.net
 [45.14.194.44])
	by alsa1.perex.cz (Postfix) with ESMTP id C5C2DF8001D
	for <alsa-devel@alsa-project.org>; Fri, 11 Dec 2026 22:56:06 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz C5C2DF8001D
Content-Type: text/plain; charset="utf-8"
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: base64
From: GitHub pull_request - opened <github@alsa-project.org>
To: alsa-devel@alsa-project.org
Message-Id: <18f051c7142f9200-webhooks-bot@alsa-project.org>
In-Reply-To: <alsa-project/alsa-ucm-conf/pr/952@alsa-project.org>
References: <alsa-project/alsa-ucm-conf/pr/952@alsa-project.org>
Subject: Add ALSA UCM2 profile for the Audient EVO8 USB audio interface
 (`2708:0007`)
Date: Fri, 11 Dec 2026 22:56:09 +0100 (CET)
Message-ID-Hash: LTIUNQSKK4C4LDGRF5PYR662GG5FSF25
X-Message-ID-Hash: LTIUNQSKK4C4LDGRF5PYR662GG5FSF25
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
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/LTIUNQSKK4C4LDGRF5PYR662GG5FSF25/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>

YWxzYS1wcm9qZWN0L2Fsc2EtdWNtLWNvbmYgcHVsbCByZXF1ZXN0ICM5NTIgd2FzIG9wZW5lZCBm
cm9tIEpNV2Fsa21hbjoKCkEgZmV3IG1vbnRocyBhZ28gSSB0cmllZCBjcmVhdGluZyBhIHNwbGl0
IGZpbGUgZm9yIHRoZSBBdWRpZW50IGV2bzggYW5kIEBtb3RvbGF2IHJlY29tbWVuZGVkIG1lIHRv
IHBvbGlzaCBpdCBhbmQgbWFrZSBpdCBhIGZ1bGwgY29tbWl0LiBTbyBoZXJlIEkgYW0gYWZ0ZXIg
YSBiaXQgb2YgYSByaWRlISBJJ3ZlIHRyaWVkIHRoaXMgZm9yIGEgY291cGxlIG9mIGRheXMgd2l0
aCBteSBoYXJkd2FyZSBhbmQgaGF2ZW4ndCBoYWQgYW55IHByb2JsZW0gd2hhdC1zby1ldmVyIHRo
dXMgZmFyLiBBbnkgcmVjb21tZW5kYXRpb25zIHBsZWFzZSBsZXQgbWUga25vdywgYW5kIEkgaG9w
ZSB0aGlzIGhlbHBzIGEgbG90IG1vcmUgcGVvcGxlCgojIyMgU3VtbWFyeQoqIFJlZ2lzdGVycyBg
VVNCMjcwODowMDA3YCBpbiBgdWNtMi9VU0ItQXVkaW8vVVNCLUF1ZGlvLmNvbmZgIHBvaW50aW5n
IHRvIGBBdWRpZW50L0F1ZGllbnQtRVZPOC0wMDA3LmNvbmZgLgoqIEFkZHMgYHVjbTIvVVNCLUF1
ZGlvL0F1ZGllbnQvQXVkaWVudC1FVk84LTAwMDcuY29uZmAgd2l0aCBgSGlGaWAgc3BsaXQtUENN
IHJvdXRpbmcgYW5kIGBEaXJlY3RgIDZ4NiB1c2UtY2FzZSBzdXBwb3J0LgoqIEFkZHMgYHVjbTIv
VVNCLUF1ZGlvL0F1ZGllbnQvQXVkaWVudC1FVk84LUhpRmktMDAwNy5jb25mYCB3aXRoIGBTcGxp
dFBDTWAgbWFjcm9zIGZvciA2LWNoYW5uZWwgcGxheWJhY2sgYW5kIDYtY2hhbm5lbCBjYXB0dXJl
LgoKIyMjIEhhcmR3YXJlIENoYW5uZWwgTGF5b3V0ICg2LWluIC8gNi1vdXQpCiogKipQbGF5YmFj
ayAoYEhpRmlgKToqKgogICogYEhlYWRwaG9uZXNgIChDaCAw4oCTMSk6IE91dHB1dHMgMeKAkzIg
KE1haW4pCiAgKiBgTGluZTFgIChDaCAy4oCTMyk6IE91dHB1dHMgM+KAkzQgKEFsdCkKICAqIGBM
aW5lMmAgKENoIDTigJM1KTogTG9vcGJhY2sgT3V0CiogKipDYXB0dXJlIChgSGlGaWApOioqCiAg
KiBgTWljMWDigJNgTWljNGAgKENoIDDigJMzKTogTW9ubyBNaWMgLyBMaW5lIC8gSW5zdHJ1bWVu
dCBpbnB1dHMgMeKAkzQKICAqIGBMaW5lM2AgKENoIDTigJM1KTogU3RlcmVvIExvb3BiYWNrIElu
CiogKipEaXJlY3QgKGBEaXJlY3RgKToqKiBSYXcgNi1jaGFubmVsIHBsYXliYWNrIGFuZCBjYXB0
dXJlIGFjY2Vzcy4KCiMjIyBUZXN0aW5nCiogVGVzdGVkIG9uIHJlYWwgaGFyZHdhcmUgd2l0aCBg
YWxzYXVjbWAgYW5kIFBpcGVXaXJlIChgd3BjdGwgc3RhdHVzYCkgYWNyb3NzIHBsYXliYWNrIGFu
ZCBjYXB0dXJlIGRldmljZXMuCgo8ZGV0YWlscz4KPHN1bW1hcnk+YWxzYS1pbmZvLnNoIG91dHB1
dCAoQXVkaWVudCBFVk84IDI3MDg6MDAwNyk8L3N1bW1hcnk+CgpbZXZvOC1hbHNhLWluZm8udHh0
XShodHRwczovL2dpdGh1Yi5jb20vdXNlci1hdHRhY2htZW50cy9maWxlcy8zNjI0NDM0MS9ldm84
LWFsc2EtaW5mby50eHQpCgpSZXF1ZXN0IFVSTCAgIDogaHR0cHM6Ly9naXRodWIuY29tL2Fsc2Et
cHJvamVjdC9hbHNhLXVjbS1jb25mL3B1bGwvOTUyClBhdGNoIFVSTCAgICAgOiBodHRwczovL2dp
dGh1Yi5jb20vYWxzYS1wcm9qZWN0L2Fsc2EtdWNtLWNvbmYvcHVsbC85NTIucGF0Y2gKUmVwb3Np
dG9yeSBVUkw6IGh0dHBzOi8vZ2l0aHViLmNvbS9hbHNhLXByb2plY3QvYWxzYS11Y20tY29uZgo=
