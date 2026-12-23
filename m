Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21080606A31A
	for <alsa-devel@archiver.kernel.org>; Wed, 23 Dec 2026 19:53:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=CSQFPWnn
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id BCF97601FA;
	Wed, 23 Dec 2026 20:53:12 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz BCF97601FA
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1798055602;
	bh=v0aDtDZ70hryq7LBSXMpkq11+NN3jA+KVrLXmsSKl3M=;
	h=From:To:In-Reply-To:References:Subject:Date:List-Id:List-Archive:
	 List-Help:List-Owner:List-Post:List-Subscribe:List-Unsubscribe:
	 From;
	b=CSQFPWnnq+W++3EV0+QKKcCTgP1i/EN0OGaHEWmZzGgkaNz+5Vv81wshhxftgNijz
	 FeRN2HY6CZ9Jvxg4Bx3DDYsXIPZGyS4aWdSaIj2pZgQTK4T1bYCj2FGAn0L4eYwIK+
	 4soJ11Vl49hGCrqJTyoOntIWH3Okz/ivAjr2FmRM=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 381E8F80613; Wed, 23 Dec 2026 20:52:49 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id D6A72F8061D;
	Wed, 23 Dec 2026 20:52:48 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id A6B33F80549; Wed, 23 Dec 2026 20:52:44 +0100 (CET)
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Spam-Level: 
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
Authentication-Results: alsa1.perex.cz; arc=none smtp.remote-ip=45.14.194.44
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1798055563;
	b=qoDDMzSNgbm9UV3NOndyZ/ccpUQG+Z7xJgLqVibE5uYWplWWSzWc5WVksO6OpdrQpyL1
	 HsWeOTtamIz7SBRKAcVm2CYr/PGgDArpRvhhXXmQEe4ipXOS347xJ2vdTqk9nDNHwe74g
	 57kmyoabsohWIGsd/ICmyoD2cvD9snWblLb+gd7V7hG4SUQUUCeys2sLQJMScUt8wCkmw
	 rXTj/4ukgamfj8ncDEIgrqwtPb1AEpVY0BnabOmhrojzumsB0NxaAvsRkb7XEyvmhIfay
	 iLEvV7wi1adcozfBAzIOuSvauYbKKAaI51yHtd7TtbLhu9Xzw2IdI2Tet25oRNo+NvQ==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1798055563;
	h=MIME-Version:From:To:Message-Id:Subject;
	bh=v0aDtDZ70hryq7LBSXMpkq11+NN3jA+KVrLXmsSKl3M=;
	b=q47nlfo1YKVG0oy6OwomPX2DmvxD0p3FkcOUbnrYdarvR5NU7RORczVPkAeuAmT2X3Wh
	 DIDCwixvI9dESUHYmGemPm/DzWXThHX+kwEjT1CAMvlPI3rATztwui39kLwVMPfBblWCk
	 lotwJeoFkX/cJOJyuT99/fBo83DWlpwKz9vQYjVFvt2o84fRBNZR3F7zLkTg2yBVTfszG
	 cP2z1mqIghM1ZXWDPuko/nZnAsBYnQoeUYztR3zy57gdMslZtGqXTb45DQcpmyn7ew5PG
	 170TQdXisMgqGSXUZjCpEoYbhts+7uu6G8P9o260KkiDWfvmQwEDb0onn0NQhRwvZ6w==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	arc=none smtp.remote-ip=45.14.194.44
Received: from webhooks-bot.alsa-project.org (vmi2259423.contaboserver.net
 [45.14.194.44])
	by alsa1.perex.cz (Postfix) with ESMTP id 9EE0FF801F5
	for <alsa-devel@alsa-project.org>; Wed, 23 Dec 2026 20:52:42 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz 9EE0FF801F5
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
From: GitHub pull_request - opened <github@alsa-project.org>
To: alsa-devel@alsa-project.org
Message-Id: <18f3fa01de165600-webhooks-bot@alsa-project.org>
In-Reply-To: <alsa-project/alsa-lib/pr/554@alsa-project.org>
References: <alsa-project/alsa-lib/pr/554@alsa-project.org>
Subject: conf: USB-Audio: Add Framework Audio Expansion Card to the IEC958
 blacklist
Date: Wed, 23 Dec 2026 20:52:44 +0100 (CET)
Message-ID-Hash: E67DLUVTWUH7L2QO7CHPOTW2ZCY7KBKN
X-Message-ID-Hash: E67DLUVTWUH7L2QO7CHPOTW2ZCY7KBKN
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
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/E67DLUVTWUH7L2QO7CHPOTW2ZCY7KBKN/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>

alsa-project/alsa-lib pull request #554 was opened from LOLCATATONIA:

The Framework Audio Expansion Card (32ac:0010) has a 3.5mm jack and no
S/PDIF | IEC958 connector; its only output terminal is of type
Headphones (0x0302). PipeWire offers "Digital Stereo (IEC958)" and
"Digital Surround 5.1 (IEC958/AC3)" profiles for it, which open the
same PCM device as the analog output. Add it to the blacklist to
prevent it being opened.

Tested with PipeWire's spa-acp-tool: with this entry the two profiles
are no longer listed. The iec958 and a52 PCMs fail to open on the card
and front still opens.

Signed-off-by: LOLCATATONIA <AlexanderMangaard@proton.me>

Request URL   : https://github.com/alsa-project/alsa-lib/pull/554
Patch URL     : https://github.com/alsa-project/alsa-lib/pull/554.patch
Repository URL: https://github.com/alsa-project/alsa-lib
