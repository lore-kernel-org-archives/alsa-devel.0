Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A70F0606A31D
	for <alsa-devel@archiver.kernel.org>; Thu, 17 Dec 2026 12:05:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=urn5BTU3
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id F17EC601FA;
	Thu, 17 Dec 2026 13:04:52 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz F17EC601FA
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1797509103;
	bh=9PnW06jKDBI96hCw/pQYsOviVHsoGrML05ZhIWwqi0Y=;
	h=From:To:In-Reply-To:References:Subject:Date:List-Id:List-Archive:
	 List-Help:List-Owner:List-Post:List-Subscribe:List-Unsubscribe:
	 From;
	b=urn5BTU3PiwSdh1ewNjKF2z4BDiqwaAxkB1HVmJ1aGKu1yc01ikhuccVhhAnxw4sM
	 uaHLN4rELZOWp1t8Bq1YIsxKSlvOCaOt2lJVEO+kPe+NRkxVLNvwMQvm8y6rl4B9gt
	 pXMZCtwUxJ2S9PnDquNszBuvP7eG4TgpDTxIvGus=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id C427DF8061B; Thu, 17 Dec 2026 13:04:28 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id 900BDF8061A;
	Thu, 17 Dec 2026 13:04:28 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 1BC47F805A8; Thu, 17 Dec 2026 13:04:23 +0100 (CET)
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Spam-Level: 
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
Authentication-Results: alsa1.perex.cz; arc=none smtp.remote-ip=45.14.194.44
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1797509062;
	b=mSx79cUaCm7/0A7TsChuK/b2F9LbsY8kdt7HBqpScBQUeyepTMM3b8vRrmIIYpvh9wGP
	 kU+htF00ngHapqu2qE15hdG1aQt90i5+qroqjXASA2u4ehDzwczp0xxQ7SHRfQeCz14gz
	 sT3wIW1giUK1ifYia3qAqk/D0OdeFLcNX9attTQt0GhMECX/dRLA8oJU/uyQd68f1yHBm
	 +UP5HPd+ryKOHj5p7d3xyDz0sGyaKmJbAnHeimK8+7HiBywOYvjjgY0r12rOuM6mQOaaV
	 qlr5lcKlaJufD0utz5Mtm0rqjR4vX0jluCIcGdehotruuUQfXSljVzuAsOAuCwhylRw==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1797509062;
	h=MIME-Version:From:To:Message-Id:Subject;
	bh=9PnW06jKDBI96hCw/pQYsOviVHsoGrML05ZhIWwqi0Y=;
	b=o5O8zJg8oU99T4D/DcHY7XunBX5EEPQPgISKrGIIEG1Y9jqnx1cKtUUmEIDthshsjWlg
	 f34I3E53mfWZjrxmTDJ2e8aR+8N3UZCyCQXtscHW2w84TdtjDNEFjqmKrbfAIWSNco186
	 pAakAIPMigG+siA6d7+qYOzKACjyiUEJdml7nWm5F+hBVeO07LS4zJyCYlwJc9XAPHOwC
	 Tarmx1VxCrwDy9oodNoLZG8fxnMChK7EQgvAUP2nyeJppL3ZllW33OFMKKvW6hIkqkHSE
	 HqW6ki+bHX5sqb9XqGUmGk231Xa4yddPOtvCdcv7GGGvZ+xjWuLEj8pciJYEQErWusQ==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	arc=none smtp.remote-ip=45.14.194.44
Received: from webhooks-bot.alsa-project.org (vmi2259423.contaboserver.net
 [45.14.194.44])
	by alsa1.perex.cz (Postfix) with ESMTP id 3A443F80518
	for <alsa-devel@alsa-project.org>; Thu, 17 Dec 2026 13:04:20 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz 3A443F80518
Content-Type: text/plain; charset="utf-8"
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: base64
From: GitHub pull_request - opened <github@alsa-project.org>
To: alsa-devel@alsa-project.org
Message-Id: <18f208f79dbccd00-webhooks-bot@alsa-project.org>
In-Reply-To: <alsa-project/alsa-ucm-conf/pr/961@alsa-project.org>
References: <alsa-project/alsa-ucm-conf/pr/961@alsa-project.org>
Subject: 
 =?utf-8?q?ucm2=3A_sof-hda-dsp=3A_fix_inverted_Headphones/Speaker_conditions_in_HiFi=E2=80=A6?=
Date: Thu, 17 Dec 2026 13:04:23 +0100 (CET)
Message-ID-Hash: MGMMFHKTOGCOAZPF6FMNMB3KU3DARALV
X-Message-ID-Hash: MGMMFHKTOGCOAZPF6FMNMB3KU3DARALV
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
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/MGMMFHKTOGCOAZPF6FMNMB3KU3DARALV/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>

YWxzYS1wcm9qZWN0L2Fsc2EtdWNtLWNvbmYgcHVsbCByZXF1ZXN0ICM5NjEgd2FzIG9wZW5lZCBm
cm9tIHNpbmdhbHN1OgoK4oCmLXNvZgoKQ29tbWl0IDM0Yzc5ZGEgKCJIREEtYW5hbG9nOiBBZGQg
b3V0cHV0IHdoZW4gb25seSAnTWFzdGVyIFBsYXliYWNrJyBjb250cm9sIGV4aXN0cyIpIHJlcGxh
Y2VkIHRoZSBDb250cm9sRXhpc3RzIGNvbmRpdGlvbnMgd2l0aCBTdHJpbmcgRW1wdHkgY2hlY2tz
IG9mICR7dmFyOmhwdm9sfSBhbmQgJHt2YXI6c3Brdm9sfSwgYnV0IGtlcHQgdGhlIFNlY3Rpb25E
ZXZpY2UgaW4gdGhlIFRydWUgYnJhbmNoLiBUaGUgU09GIERSQywgSUlSIGFuZCBGSVIgZW5hYmxl
IHNlcXVlbmNlcyBhcmUgbm93IGF0dGFjaGVkIG9ubHkgd2hlbiB0aGUgZGV2aWNlIGRvZXMgbm90
IGV4aXN0LgoKV2l0aCBib3RoIEhlYWRwaG9uZXMgYW5kIFNwZWFrZXIgcHJlc2VudCwgbmVpdGhl
ciBkZXZpY2UgZ2V0cyB0aGUgc2VxdWVuY2VzLiBUaGUgRFJDIHN3aXRjaCBzdGF5cyBhdCBpdHMg
dG9wb2xvZ3kgZGVmYXVsdCBhbmQgZG9lcyBub3QgZm9sbG93IHRoZSBvdXRwdXQgKGl0IHNob3Vs
ZCBiZSBvZmYgZm9yIGhlYWRwaG9uZXMgYW5kIG9uIGZvciB0aGUgc3BlYWtlciksIGFuZCB0aGUg
cGVyLWRldmljZSBFUSBibG9icyBhcmUgbmV2ZXIgbG9hZGVkLgoKTW92ZSB0aGUgU2VjdGlvbkRl
dmljZSB0byB0aGUgRmFsc2UgYnJhbmNoLgoKRml4ZXM6IDM0Yzc5ZGEgKCJIREEtYW5hbG9nOiBB
ZGQgb3V0cHV0IHdoZW4gb25seSAnTWFzdGVyIFBsYXliYWNrJyBjb250cm9sIGV4aXN0cyIpCgpS
ZXF1ZXN0IFVSTCAgIDogaHR0cHM6Ly9naXRodWIuY29tL2Fsc2EtcHJvamVjdC9hbHNhLXVjbS1j
b25mL3B1bGwvOTYxClBhdGNoIFVSTCAgICAgOiBodHRwczovL2dpdGh1Yi5jb20vYWxzYS1wcm9q
ZWN0L2Fsc2EtdWNtLWNvbmYvcHVsbC85NjEucGF0Y2gKUmVwb3NpdG9yeSBVUkw6IGh0dHBzOi8v
Z2l0aHViLmNvbS9hbHNhLXByb2plY3QvYWxzYS11Y20tY29uZgo=
