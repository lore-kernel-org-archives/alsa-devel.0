Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E613606A31C
	for <alsa-devel@archiver.kernel.org>; Sun, 29 Nov 2026 18:56:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=V9TkkuhS
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id 17715601AC;
	Sun, 29 Nov 2026 19:56:06 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz 17715601AC
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1795978576;
	bh=3sjiiVE7FSfqlGJoEGsKidEOR6Xzsq0q4H0P2RmYp6k=;
	h=From:To:In-Reply-To:References:Subject:Date:List-Id:List-Archive:
	 List-Help:List-Owner:List-Post:List-Subscribe:List-Unsubscribe:
	 From;
	b=V9TkkuhS6m+TMXjLoM3WUB80fbTdPURjgLERne+TzDFRY78NBGpBdEPvpNaBBeBPV
	 CqKc9FEffDJgooi7HhrHBgaCvvy9VLjyNTfs/LhT0QvRTFP5SecjCHNRh56MabnKbh
	 NQOwJSNbd9d0MDwil3sVtmkQXeu1w888nTxkdH/s=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id ECC11F805C6; Sun, 29 Nov 2026 19:55:53 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id 8E2E1F805F0;
	Sun, 29 Nov 2026 19:55:52 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 2E7DBF80518; Sun, 29 Nov 2026 19:55:40 +0100 (CET)
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Spam-Level: 
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
Authentication-Results: alsa1.perex.cz; arc=none smtp.remote-ip=45.14.194.44
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1795978537;
	b=bwY8On7XvODnk9i3hQvCX8vt2dwkBGnSCJz221bfb9gh7QlX2apoIATAxAFa6WYdhC/p
	 cQnFmWAQw80zSYXTOuIhAIwxtA//xshnwqwm+vxY+jJW9JpA1wG9SjDaowfhIMVuHrouQ
	 zVbctHjRlWucKAPEfD26z8dzWKfzEHyXVPcDyHVe5dDyF3HGJmtez6/ufIapE31UUzqIC
	 Sllf3mH28bTcn2u7ZkoIi7+/G6FS/z30Dvr6jcpI1B5roHo0xsokS0RYVV3DIO3WBQsNC
	 WYG8U9MxPAZbWuoCPDRCnI5Ckl3MnmsElmW23pjdZLrIXsDiqLeKR9+8W26tn/kaDJA==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1795978537;
	h=MIME-Version:From:To:Message-Id:Subject;
	bh=3sjiiVE7FSfqlGJoEGsKidEOR6Xzsq0q4H0P2RmYp6k=;
	b=J1OO9vzKOO6mCKL7XedDrsLcxeYuHvVeNXEjk1YFtTfZBW5J9wXdbKXOujCuInznMIhN
	 3ZhzZvJAdLeJ74sorBABYyhIANYInZsdzuyNF0XW7gwrtMHjacVnO9Lj0awplt9wX14R6
	 Aoys0qqJq96Yn/HYlu0vo6lcNI5LklGALSPKUXPOe2de8Zqsw4xum/DQOWCqkuHS4eOuA
	 +nDHLzBNhPik+ND8x3Eb+65qyy6a+igVmOTH2rVODudzeRdq87Rlf6Zvr9hHXHGZhn9Lm
	 cTQDzumLR4a2qQCiewWPq0u/mdRZxxoFlzITbioTKKHwBXaq1qTdiXp2F/vZiiElNAw==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	arc=none smtp.remote-ip=45.14.194.44
Received: from webhooks-bot.alsa-project.org (vmi2259423.contaboserver.net
 [45.14.194.44])
	by alsa1.perex.cz (Postfix) with ESMTP id AF60AF80301
	for <alsa-devel@alsa-project.org>; Sun, 29 Nov 2026 19:55:35 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz AF60AF80301
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
From: GitHub pull_request - opened <github@alsa-project.org>
To: alsa-devel@alsa-project.org
Message-Id: <18ec98f65c39d100-webhooks-bot@alsa-project.org>
In-Reply-To: <alsa-project/alsa-ucm-conf/pr/932@alsa-project.org>
References: <alsa-project/alsa-ucm-conf/pr/932@alsa-project.org>
Subject: ucm2: Qualcomm: glymur: add Microsoft Surface Laptop 8
Date: Sun, 29 Nov 2026 19:55:40 +0100 (CET)
Message-ID-Hash: JLCU7ZXEIMFE4ZIG7EDWKKEMC7SEHFX7
X-Message-ID-Hash: JLCU7ZXEIMFE4ZIG7EDWKKEMC7SEHFX7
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
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/JLCU7ZXEIMFE4ZIG7EDWKKEMC7SEHFX7/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>

alsa-project/alsa-ucm-conf pull request #932 was opened from birkskyum:

Adds the UCM2 HiFi profile and `glymur.conf` DMI match for the Microsoft Surface Laptop 8 (13.8-inch and 15-inch, Snapdragon X2 Elite).

- Two WSA884x speakers on WSA1 with `WSA_RX0/1 Digital Volume 81` (-3 dB) and `PA Volume 6` (0 dB) matching the Surface Laptop 8 machine driver ceiling.
- Two internal VA DMICs (`DMIC0`, `DMIC1`).
- DMI regex matches both `Surface Laptop 13.8in 8th Ed Snapdragon` and `Surface Laptop 15in 8th Ed Snapdragon`.

Validated locally with `alsa-tests/python/ucm-validator2` (`make configs`). Pairs with https://github.com/linux-msm/audioreach-topology/pull/96.

Request URL   : https://github.com/alsa-project/alsa-ucm-conf/pull/932
Patch URL     : https://github.com/alsa-project/alsa-ucm-conf/pull/932.patch
Repository URL: https://github.com/alsa-project/alsa-ucm-conf
