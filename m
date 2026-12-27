Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56EE4606A31F
	for <alsa-devel@archiver.kernel.org>; Sun, 27 Dec 2026 22:23:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=ENYp1sWQ
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id C48DD6016B;
	Sun, 27 Dec 2026 23:22:56 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz C48DD6016B
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1798410186;
	bh=3cU8vRvJnEuTDp2AHx3Fl2ZpSsyREdw30BuDr+6cpPc=;
	h=From:To:In-Reply-To:References:Subject:Date:List-Id:List-Archive:
	 List-Help:List-Owner:List-Post:List-Subscribe:List-Unsubscribe:
	 From;
	b=ENYp1sWQp+hXTk+xM5yWtbEpcGn087tYMX3diCmMifsmXLxEOyfZ2r3kytYBYFKSL
	 58w9Eb0psVd1BlSgeGWsLYn7RE3X9DWNuiGyqZw8uqIa0E9v7Lq0pPw3XYtrRWldqU
	 5Q6vB2gh/zsCA33TiX+Jvc2bSOKd+zyytCN8gNCc=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id B233BF805FB; Sun, 27 Dec 2026 23:22:32 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id EF515F805F2;
	Sun, 27 Dec 2026 23:22:31 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 3C5B9F802DB; Sun, 27 Dec 2026 23:22:25 +0100 (CET)
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Spam-Level: 
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
Authentication-Results: alsa1.perex.cz; arc=none smtp.remote-ip=45.14.194.44
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1798410144;
	b=cb1wJO0FDYrcUxu0dlNvDuJLXExvkf2dWKCgB9qgWXifVcBWEBcXx8zzqKBA5eisUWjv
	 OkkomgHKM77KxJcIikTH2+lOMB7yn50a95Mk7AKODnu6cfiVys7A2WOdgU7W/9TUH+8uy
	 1IlgStMpT07LpbKLmbxUiH5KR5Lp1uqskyuetzEWQeZ2pcpo+btFkt9Kg2i3bjrvB8L6C
	 sBMaroO7HCJcx20ts5XwPAnBRpf8GxdMRsoVMvYUvxBt1X6wxcvA+TO7+tTxL1AI7TEPl
	 ziZFkIE5+e8StlWCgilCGPgsyflZ/EvvQKlvJTbgZNhBXCWaGSp54aE9KjjZyKDqjEg==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1798410144;
	h=MIME-Version:From:To:Message-Id:Subject;
	bh=3cU8vRvJnEuTDp2AHx3Fl2ZpSsyREdw30BuDr+6cpPc=;
	b=O1p3/bOTYr3pm7WeRKs1Tifm2hc1+9eScyOlSyM2+lt85OGJeCge3b9uLMuAtYIjFz2u
	 bsYHDg4ygbhhe4VEP8T6y5VBZat5eql7UZCFYpmZkXGE+smYXQuX+nF65nAvZk6pubYBg
	 UJ121xPUIXF5wBvKok8EX4gtczd+M5JLNpJMzbdlVZceEXZPx4Z0cO7+T74SpPCf4QG0n
	 iF0syBGJ0fSJ/dAPTKWEPRg+wwkZe6/z5m7qVoRmct1bE5CpxchQx3ajFTQAjyeAH8tAb
	 XxMVKrWmk1qOF05cSggLVDGgvnBUzDDyTyqcMjnQ5I/na+tDrSJOKitsEaFwODWpcXw==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	arc=none smtp.remote-ip=45.14.194.44
Received: from webhooks-bot.alsa-project.org (vmi2259423.contaboserver.net
 [45.14.194.44])
	by alsa1.perex.cz (Postfix) with ESMTP id 5E486F80020
	for <alsa-devel@alsa-project.org>; Sun, 27 Dec 2026 23:22:23 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz 5E486F80020
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
From: GitHub pull_request - edited <github@alsa-project.org>
To: alsa-devel@alsa-project.org
Message-Id: <18f53c7f21eb3d00-webhooks-bot@alsa-project.org>
In-Reply-To: <alsa-project/alsa-ucm-conf/pr/979@alsa-project.org>
References: <alsa-project/alsa-ucm-conf/pr/979@alsa-project.org>
Subject: Fix MediaTek RT5650 jack detection
Date: Sun, 27 Dec 2026 23:22:25 +0100 (CET)
Message-ID-Hash: U2H42ZPIAJQMENTKSQZF6CMZUWVQB2XX
X-Message-ID-Hash: U2H42ZPIAJQMENTKSQZF6CMZUWVQB2XX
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
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/U2H42ZPIAJQMENTKSQZF6CMZUWVQB2XX/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>

alsa-project/alsa-ucm-conf pull request #979 was edited from paulmenzel:

Tested on Acer Chromebook R13.

Request URL   : https://github.com/alsa-project/alsa-ucm-conf/pull/979
Patch URL     : https://github.com/alsa-project/alsa-ucm-conf/pull/979.patch
Repository URL: https://github.com/alsa-project/alsa-ucm-conf
