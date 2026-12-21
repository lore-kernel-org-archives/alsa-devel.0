Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02DF6606A31A
	for <alsa-devel@archiver.kernel.org>; Mon, 21 Dec 2026 06:30:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=mcwIo6Aa
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id 1F492601F4;
	Mon, 21 Dec 2026 07:30:13 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz 1F492601F4
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1797834623;
	bh=dX06ICzAqOQk2AF3Ndvjn3a66B+STtpLvWF/A3EW/aA=;
	h=From:To:In-Reply-To:References:Subject:Date:List-Id:List-Archive:
	 List-Help:List-Owner:List-Post:List-Subscribe:List-Unsubscribe:
	 From;
	b=mcwIo6Aa/HQf7cIQ4ay7qxhdxmNA5YLyBSVybvpOkZTAJ026Oy88iCOFUib7Vh4rG
	 gkTD6xawNYcJgCYoe05opFXttpHdZMeK50zStqCeoNLa9hpLHmq48F+IjaP934vi/k
	 Q9cdFkFemNUHUruHJw0p6Vmbc/dMmoUNxISXRW34=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id B1868F80620; Mon, 21 Dec 2026 07:29:49 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id 809C2F80602;
	Mon, 21 Dec 2026 07:29:49 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 29B16F8053D; Mon, 21 Dec 2026 07:29:44 +0100 (CET)
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Spam-Level: 
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
Authentication-Results: alsa1.perex.cz; arc=none smtp.remote-ip=45.14.194.44
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1797834583;
	b=YgQB1roUG+58oi5oDj4Wyvmn29+lnND10V8UjIpGysdzihM1JEQnadbuVhdz6cIpaMrO
	 KBmNZ0o8CuTfXUwRW+tp9St7YKIawm7DAvGxOW6aGuuwrTmOj1LsWlGn3Cxx+HcIh2Pgt
	 3yyMJy7lEyW0M3ceg+qyRz/nw3Ff/HYi8Gj6FTxQdU+miPU7R5LUumH2NHksFTPu7EX2d
	 LnybdAl5TuYrDmUhMBGxfL4Wd7do6b4vauX5NF2nR1eArhWPrQ1sTXoQJQ0ZTW3b5i9tk
	 FcwKzjYGBCRsuNPKpExxwqgHBGi18gEbIL8KrBC2JnL7mqHH/E6GYHEw5g9R9C2QXCQ==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1797834583;
	h=MIME-Version:From:To:Message-Id:Subject;
	bh=dX06ICzAqOQk2AF3Ndvjn3a66B+STtpLvWF/A3EW/aA=;
	b=sU6qwpBcSYxtfX72MtSoIEH+BsTzV0KI9krH0Mq9YIMboeWyNs41wCQK8Qoy3V+Imj5m
	 7AZMjQ4A94F9GTUoggHdUpo3n85d+KRvvS/NnP0W3h8Hz5AY28ot297zFKqj0w4nkaFYU
	 mSKojmfX4fCVhwD1cSHZTyATGDGVy9MZkFuWnD7QFcErBtZlKesj4pCcqs10p5a7Z8Z0B
	 vCNSsNeBackrJO1tvxl1k+0pqiuJHV1AaZlMsP3PgEMglWmzz1+DJXv9RQP3pjLeYfgIi
	 SJfLbZkSC9n/BArdEviFxUyvYOQt9pjVuEF78PM20XbxXPSA/x2gnk5UWIdNR4llgYA==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	arc=none smtp.remote-ip=45.14.194.44
Received: from webhooks-bot.alsa-project.org (vmi2259423.contaboserver.net
 [45.14.194.44])
	by alsa1.perex.cz (Postfix) with ESMTP id 6FABEF80149
	for <alsa-devel@alsa-project.org>; Mon, 21 Dec 2026 07:29:41 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz 6FABEF80149
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
From: GitHub pull_request - opened <github@alsa-project.org>
To: alsa-devel@alsa-project.org
Message-Id: <18f33106cc288600-webhooks-bot@alsa-project.org>
In-Reply-To: <alsa-project/alsa-ucm-conf/pr/967@alsa-project.org>
References: <alsa-project/alsa-ucm-conf/pr/967@alsa-project.org>
Subject: ucm2: MediaTek: mt8365-evk: Declare each verb only for its own card
Date: Mon, 21 Dec 2026 07:29:44 +0100 (CET)
Message-ID-Hash: TOVGIR4FQHNIGSLNRJ3LIGQV4XQGUC4R
X-Message-ID-Hash: TOVGIR4FQHNIGSLNRJ3LIGQV4XQGUC4R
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
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/TOVGIR4FQHNIGSLNRJ3LIGQV4XQGUC4R/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>

alsa-project/alsa-ucm-conf pull request #967 was opened from tzuhsien-kao:

The HiFi and SOF verbs of mt8365-evk are both declared in the shared `init.conf`, which is included by the configs of both cards. So the HiFi card (`mt8365-evk`) also lists SOF, and the SOF card (`sof-mt8365-evk`) also lists HiFi. On the HiFi card the SOF verb uses the HiFi PCMs, and its Mic2 points at `hw:CardId,19`, which does not exist there.

This moves each `SectionUseCase` into the config of its card, as intended by 63f161c. `init.conf` keeps the shared BootSequence.

Tested on a Genio 350 EVK (Ubuntu 24.04, kernel 6.8.0-1008-mtk):

| Card | `alsaucm list _verbs` before | after |
| --- | --- | --- |
| `mt8365-evk` (without `audio-sof.dtbo`) | HiFi, SOF | HiFi |
| `sof-mt8365-evk` (with `audio-sof.dtbo`) | HiFi, SOF | SOF |

With the change, playback and capture work on every device of the remaining verb, both directly with `aplay`/`arecord` on the UCM PCMs and through PipeWire. PipeWire already hid the extra verb before this change, since its PCMs cannot be opened, so the profiles it offers are unchanged.

Request URL   : https://github.com/alsa-project/alsa-ucm-conf/pull/967
Patch URL     : https://github.com/alsa-project/alsa-ucm-conf/pull/967.patch
Repository URL: https://github.com/alsa-project/alsa-ucm-conf
