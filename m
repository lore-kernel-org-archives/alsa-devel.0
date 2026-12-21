Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A08C606A31A
	for <alsa-devel@archiver.kernel.org>; Mon, 21 Dec 2026 21:52:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=M3SG5RZi
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id 06673603B9;
	Mon, 21 Dec 2026 22:52:30 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz 06673603B9
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1797889960;
	bh=AyDyLHT4ijlTELpvrcLsHo8i2aIpC7q8m9veCFCKx3M=;
	h=From:To:In-Reply-To:References:Subject:Date:List-Id:List-Archive:
	 List-Help:List-Owner:List-Post:List-Subscribe:List-Unsubscribe:
	 From;
	b=M3SG5RZiEiJfsULLvljflZmEnkzzgscxulsCRHF+bBjRtqG1AShI9Fk0ui72xLs30
	 fb+FaVfvp5phdfI9iPSc3I94r6vO5YCvtB8/Ca+GC6qjgvE1TZdGogwmTW81Yzlwgf
	 vxltY3xmwyOf+bBnkzhAwasj8v78WZ+9isKBEvLM=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 73B80F80610; Mon, 21 Dec 2026 22:52:07 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id 2A752F8053D;
	Mon, 21 Dec 2026 22:52:07 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 83F83F8053D; Mon, 21 Dec 2026 22:52:01 +0100 (CET)
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Spam-Level: 
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
Authentication-Results: alsa1.perex.cz; arc=none smtp.remote-ip=45.14.194.44
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1797889920;
	b=eSk+06GlmzQ50OxvJi7NbwNiDuFguMDaRNS1rniQuGSnhQcSsgem/BQYV5RxsjgLkJTJ
	 LWv3XkXyqrW88vURuFiFUsu2q2TlOYcn9tUefRXiRQrLPandY4aDivGyW9JKvhBY73wUx
	 z0B+YvH8ZC/QdHUOtjtz8sXXDDcEilDEmQdYzrZG/veKgd/5X0fhvPpLH4ysj8fZAmEE5
	 QY1+dydzfhwg7RGpXPr9lYBc6jIJArTWP1IXGUXTTY9gpwh0LbXDe+EClFLcE5E2sznjH
	 FEXu9Q4FX1qFK2UBXgV9wZXvlw2KD4CoiWD9806ZZTzg86V7QarLDqyb0ZHDJ2MWcZg==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1797889920;
	h=MIME-Version:From:To:Message-Id:Subject;
	bh=AyDyLHT4ijlTELpvrcLsHo8i2aIpC7q8m9veCFCKx3M=;
	b=hRDRTftHIppoI2D4NddJZx/j+hPbQj/LorN+oUxaASL43iBHO7ZoSPB4diM5XsY9WjUh
	 TVIbTsLhD4wyALRWVsqJM4vUArvJvUmuC/kbPAjGkjHkcGhfOn553mFvTD1JtPFSGRysx
	 24vYImYdl7XEQvaN0mi9V3lPqcbsc9Zha4GAJqysbjOx595WxebPbMYW8GH0q/0PT5qwx
	 LISR9sCyfU9LXExx6NbU83Xr0e7wwdll54pD4pyHQX9GXsGCo3SEL5QC5UKG+4uSeMw17
	 icrm/y3vO9HY3XzxDXogLQuHqrJhD7twHRq9cOyCWuGMoNKpCvojdYmf67M6ZgS8HpQ==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	arc=none smtp.remote-ip=45.14.194.44
Received: from webhooks-bot.alsa-project.org (vmi2259423.contaboserver.net
 [45.14.194.44])
	by alsa1.perex.cz (Postfix) with ESMTP id CEB91F8049C
	for <alsa-devel@alsa-project.org>; Mon, 21 Dec 2026 22:51:59 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz CEB91F8049C
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
From: GitHub pull_request - edited <github@alsa-project.org>
To: alsa-devel@alsa-project.org
Message-Id: <18f3635b1f451d00-webhooks-bot@alsa-project.org>
In-Reply-To: <alsa-project/alsa-ucm-conf/pr/826@alsa-project.org>
References: <alsa-project/alsa-ucm-conf/pr/826@alsa-project.org>
Subject: ucm2: USB-Audio: add Topping M62 configuration
Date: Mon, 21 Dec 2026 22:52:01 +0100 (CET)
Message-ID-Hash: UF4O3IIVQR6R5DOWZABC3WIMR35J5YFU
X-Message-ID-Hash: UF4O3IIVQR6R5DOWZABC3WIMR35J5YFU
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
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/UF4O3IIVQR6R5DOWZABC3WIMR35J5YFU/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>

alsa-project/alsa-ucm-conf pull request #826 was edited from NTMan:

ucm2: USB-Audio: add Topping M62 configuration

In Live Streaming and Pro Audio modes, the Topping M62 exposes a
10-channel playback PCM and a 16-channel capture PCM without channel
positions. PipeWire exposes all five stereo playback pairs as a
single sink and all inputs as a single source.

Use the high byte of bcdDevice to distinguish the three operating
modes. When both hardware source selectors are available, route
Playback 1/2 to Headphones and Playback 3/4 to OTG OUT, bypassing
the onboard mixer. Bind each output to its own hardware volume
and mute controls. Otherwise, expose all five stereo playback pairs.

Split capture into two mono inputs, AUX, Bluetooth, OTG IN and four
stereo loopback pairs. In Mobile mode, expose one stereo output
and the Recording mix.

Keep the raw PCMs available through the Direct use case.

Signed-off-by: Mikhail Gavrilov <mikhail.v.gavrilov@gmail.com>

Request URL   : https://github.com/alsa-project/alsa-ucm-conf/pull/826
Patch URL     : https://github.com/alsa-project/alsa-ucm-conf/pull/826.patch
Repository URL: https://github.com/alsa-project/alsa-ucm-conf
