Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F49D606A31D
	for <alsa-devel@archiver.kernel.org>; Thu, 17 Dec 2026 22:01:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=KnJpIi4Y
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id AC00260200;
	Thu, 17 Dec 2026 23:01:06 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz AC00260200
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1797544876;
	bh=Z9t+W/x9A7pfOSgCtCZrpTVCNVfeaWuukl49qkXmz3E=;
	h=From:To:In-Reply-To:References:Subject:Date:List-Id:List-Archive:
	 List-Help:List-Owner:List-Post:List-Subscribe:List-Unsubscribe:
	 From;
	b=KnJpIi4YWFrlT3iI4nIH884NXZvOjNt4UteYO9MWssjKJccF+5BvOFhe6ueN/M4iz
	 9ktGsSnrA+lXlqiDtUwPt5VM3LXD5ddOiJWyXRxzsLM3qRTN9jxfInjpWtyGiapBHl
	 7g7IWcJZMaxFI0tiRyxVgNDDqwN/joaXT0szqO/8=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 2D03BF80608; Thu, 17 Dec 2026 23:00:42 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id A5CB4F80600;
	Thu, 17 Dec 2026 23:00:42 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 62ACCF805A8; Thu, 17 Dec 2026 23:00:36 +0100 (CET)
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Spam-Level: 
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
Authentication-Results: alsa1.perex.cz; arc=none smtp.remote-ip=45.14.194.44
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1797544835;
	b=Idb4gD7uDjz3jdreDR6F2wPJyOSnkQFoOBs7FtuvSq/Kgx1LQ431H6cqH4Zr/LPmVVxL
	 04pS0rDgmh1OcAXjQDr87/jcHwAi3vcxN3YzM5IaOtZOmA2ROkW1Y2lh18oOOSNa27Wci
	 a26ubS0CR81o/QgOhqBtO2uEM0uWsdm+y4/SQ8w1dBV4hN101v9L9LK2gaq762EWVibFC
	 QWNnM0jq1UftzgP6qi/P1YLK4OMijNbGIrSM/Pfgq5jkQJ8s07yPw4+2Fn7vBOvLqvykm
	 fKo4jF4ur7DKtDB8yPwNYiRXjGoBPa8lSyaIKy/fmuKKDgaxurcOGPOneCBQqxp0Csw==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1797544835;
	h=MIME-Version:From:To:Message-Id:Subject;
	bh=Z9t+W/x9A7pfOSgCtCZrpTVCNVfeaWuukl49qkXmz3E=;
	b=qtbh7LmoAnJ3HDnc+UmAMvTEiM+ZshrPyLYlrxxzwBbe8dVLTUqjG88A7XMHku4KjqQa
	 S6K3OVcd2ucLOK23PgFOmtcMvdxumzIKis76FzY2PNj/5tXFLvU2uo1yeiRzLrLidS2mF
	 7EQXXqcvRxNjl37Ic0pTjE1K0V4jVy7EE0WOhJBaXJCpNp2EMKjv9c82RD9ayOsvt8cFu
	 XVnrNLnj6FU9QxBoyFg/a8IjsOig32z4a7ALIsEpOhyVaCB4zMQDMiAtAoSQONJXYsZXM
	 JKvmi9s7nfc+aUhQgjk1cZhT9Cse1HxBF0XtwgaS2akkiCAV7UGVkMKLZmhMCZJkGVw==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	arc=none smtp.remote-ip=45.14.194.44
Received: from webhooks-bot.alsa-project.org (vmi2259423.contaboserver.net
 [45.14.194.44])
	by alsa1.perex.cz (Postfix) with ESMTP id 41412F800E4
	for <alsa-devel@alsa-project.org>; Thu, 17 Dec 2026 23:00:33 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz 41412F800E4
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
From: GitHub pull_request - edited <github@alsa-project.org>
To: alsa-devel@alsa-project.org
Message-Id: <18f22980a2380f00-webhooks-bot@alsa-project.org>
In-Reply-To: <alsa-project/alsa-ucm-conf/pr/826@alsa-project.org>
References: <alsa-project/alsa-ucm-conf/pr/826@alsa-project.org>
Subject: ucm2: USB-Audio: add Topping M62 configuration
Date: Thu, 17 Dec 2026 23:00:36 +0100 (CET)
Message-ID-Hash: 7B6RLHAVICLOND3BC7LOJ6V7DENV3W2I
X-Message-ID-Hash: 7B6RLHAVICLOND3BC7LOJ6V7DENV3W2I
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
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/7B6RLHAVICLOND3BC7LOJ6V7DENV3W2I/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>

alsa-project/alsa-ucm-conf pull request #826 was edited from NTMan:

ucm2: USB-Audio: add Topping M62 configuration

In Live Streaming and Pro Audio modes, the Topping M62 exposes a
10-channel playback PCM and a 16-channel capture PCM. The USB
descriptors specify no channel positions. PipeWire exposes all five
stereo playback pairs as a single sink and all inputs as a single
source.

Use the high byte of bcdDevice to distinguish the three operating
modes. Split playback into five stereo pairs and capture into two
mono inputs, AUX, Bluetooth, OTG IN and four stereo loopback pairs.
In Mobile mode, expose one stereo output and the Recording mix.
Use the hardware headphone volume and input gains when available.

The five playback buses can operate simultaneously, but share a
single headphone source selector and analogue volume control.
WirePlumber enables all five devices at startup, so the last
EnableSequence determines which bus reaches the headphones.
Changing the default sink afterwards does not trigger any UCM
sequence. Each sink also maintains its own volume while the
hardware has only one.

To work around this, make the five playback devices mutually
exclusive when the kernel exposes the headphone source selector
and route the selected pair to the headphones. This limits HiFi
to one playback pair at a time. All channels remain available
through the Direct use case.

Signed-off-by: Mikhail Gavrilov <mikhail.v.gavrilov@gmail.com>

Request URL   : https://github.com/alsa-project/alsa-ucm-conf/pull/826
Patch URL     : https://github.com/alsa-project/alsa-ucm-conf/pull/826.patch
Repository URL: https://github.com/alsa-project/alsa-ucm-conf
