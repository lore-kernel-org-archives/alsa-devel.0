Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 433F3606A31A
	for <alsa-devel@archiver.kernel.org>; Sun, 27 Dec 2026 10:30:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=MhsNSnO9
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id 714AB60200;
	Sun, 27 Dec 2026 11:30:22 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz 714AB60200
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1798367432;
	bh=j2bIazCQgkxF5meeJqC2OspHA27RKqs52i91Zr1WL3k=;
	h=From:To:In-Reply-To:References:Subject:Date:List-Id:List-Archive:
	 List-Help:List-Owner:List-Post:List-Subscribe:List-Unsubscribe:
	 From;
	b=MhsNSnO92SAbNCMeVJmaXEZmtHtxtjptkx5kgT4oBdTET04AYSx0j+m6AivFcpYe2
	 1UMtKfO2dO5lCLhFZvS7j4HWRbOXytNFXrnxsiI64u6l5JBCBf1ch9Jublo8mScgCi
	 K5UbfIKq3FnvRwu8Pae1xlrqTnIZY3xt2TNcko28=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 33538F80600; Sun, 27 Dec 2026 11:29:57 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id E0A65F80602;
	Sun, 27 Dec 2026 11:29:56 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id E5369F802DB; Sun, 27 Dec 2026 11:29:50 +0100 (CET)
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Spam-Level: 
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
Authentication-Results: alsa1.perex.cz; arc=none smtp.remote-ip=45.14.194.44
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1798367390;
	b=FFUzk385n2BkQoY/vCHXt59rx5rdnfT5O2uHoDGuBElFN78fFf8rRDpoOBxwFQvbZ5H1
	 9drnnrWEhbvi+heXneDb6zcT2ZoKpp3zRhXqBPsE5j+2o+qFM98JUQqW/4BsXcDadTMDL
	 EvbEeWNsvfPwtH9/z5fd9RRpAEUKVbilD5erIPr2HQhOdJh+ed7JMSIBWeNLeVsXKs+iS
	 zjW9ccMAofL9RCXgkJIB2T6R9ZH0o4BgkIDiBmqS5ixrHgZk5FSDvBjFOgJZZDmbpE9MO
	 S28KCSOE/SNYE1XwYFyG0PjVNUeXggYJ/ABzBEacmo90NGQvdeOX7QCU+deoWPIPwyg==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1798367390;
	h=MIME-Version:From:To:Message-Id:Subject;
	bh=j2bIazCQgkxF5meeJqC2OspHA27RKqs52i91Zr1WL3k=;
	b=hz1eXl7EdYJvL8p6fst1B7fzxBDn4ibQBWQijUdqgD5Vmi2mn430cKdVpyxWjdH8zFOd
	 Z1wY/brz5HR6Ys/90TgqRby1ytfY55CWNJMfG/od2t5kiYxOfYuRJDI1Mr9NCQ/DI6K3S
	 aGgYSKZa1WvwKAlxrMB0VengjU1DrPrWhoOeB3MTTkEMdWgx6B1/xAJLFKLBiyi+BHk5x
	 SoU1hE9fFefeiPXlNX9NVQVn1ZEoS/usY8G/7QCgG1jMoLMJ4LdyEcXeWqhKtu26U+NRR
	 qjY93pGZGxr1g3R/TXBIUUG0vMLHW/3GltpRQBKFV7jOJmaT5B9xtTsSA4VCdPbXgfA==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	arc=none smtp.remote-ip=45.14.194.44
Received: from webhooks-bot.alsa-project.org (vmi2259423.contaboserver.net
 [45.14.194.44])
	by alsa1.perex.cz (Postfix) with ESMTP id 02A40F8025E
	for <alsa-devel@alsa-project.org>; Sun, 27 Dec 2026 11:29:48 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz 02A40F8025E
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
From: GitHub pull_request - opened <github@alsa-project.org>
To: alsa-devel@alsa-project.org
Message-Id: <18f5159c947df000-webhooks-bot@alsa-project.org>
In-Reply-To: <alsa-project/alsa-lib/pr/556@alsa-project.org>
References: <alsa-project/alsa-lib/pr/556@alsa-project.org>
Subject: pcm_meter: wake the scope thread when a pause is released
Date: Sun, 27 Dec 2026 11:29:50 +0100 (CET)
Message-ID-Hash: VVIRVO4JFF6WFQ36BD6EZR3ROISIXSBY
X-Message-ID-Hash: VVIRVO4JFF6WFQ36BD6EZR3ROISIXSBY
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
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/VVIRVO4JFF6WFQ36BD6EZR3ROISIXSBY/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>

alsa-project/alsa-lib pull request #556 was opened from Gjuju:

The scope thread waits on `running_cond` whenever the slave is not running, and only `snd_pcm_meter_start()` signals it.
Releasing a pause also brings the slave back to RUNNING, but goes through `snd_pcm_generic_pause()`, which does not signal: the audio plays on and the scopes stay frozen until the next start.

This gives the meter its own pause callback, which signals on release under the same mutex as start.

Tested on x86-64 with 1.2.14 plus this change and a USB DAC: play, pause, release, then count the scope updates over 4 seconds.
0 before, 199 after.
Also tested on aarch64 with a real player.
On master it is only compile-tested.

Independent of #555.

Request URL   : https://github.com/alsa-project/alsa-lib/pull/556
Patch URL     : https://github.com/alsa-project/alsa-lib/pull/556.patch
Repository URL: https://github.com/alsa-project/alsa-lib
