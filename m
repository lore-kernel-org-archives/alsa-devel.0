Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0477606A32D
	for <alsa-devel@archiver.kernel.org>; Thu,  3 Dec 2026 09:33:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=OXqeukIb
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id 38D3060329;
	Thu,  3 Dec 2026 10:33:44 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz 38D3060329
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1796290434;
	bh=rRbCfB2TTIPzzzeStV1jqG/LxzcGBSMT+Mw0/IG0SWk=;
	h=From:To:In-Reply-To:References:Subject:Date:List-Id:List-Archive:
	 List-Help:List-Owner:List-Post:List-Subscribe:List-Unsubscribe:
	 From;
	b=OXqeukIb2iwb354Bu8WwU30fH+Ed/R7wrL/sM9Qb4kSmFI8KGsSETSv9eBh1hQm4J
	 tDgwMmBms6xZ0l2HRZzBm29ndrcDou9X6ziVFf9vR0nariRwYMmRhcJgz/BHzkJWqU
	 90dVazZjb75aSZOUcAW82ZaXADYr50aaaJ7jpwy0=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 6474FF80610; Thu,  3 Dec 2026 10:33:12 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id EC2FCF8061D;
	Thu,  3 Dec 2026 10:33:11 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 45996F80605; Thu,  3 Dec 2026 10:33:06 +0100 (CET)
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Spam-Level: 
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
Authentication-Results: alsa1.perex.cz; arc=none smtp.remote-ip=45.14.194.44
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1796290385;
	b=fITRkh1Cp4oQz8htNKggnuDinptkcGGtVPwXLklP3s5AaduuwR0R43H2XSHgrfdGZNSI
	 huKcRtMQzXzBgNqEVggl8cpyxMqhQCgdV/+WwABqGXXiLuJiJAgvkvoBTTmi9UQkT0GIs
	 YvyLNULZAKCEFpd7RMHl7XXYavjQ+XxcSqnWJN8Opvr+wSnPec2zZKAwTn3uOgDc91j9P
	 c/B/UdI49BKPnBNPdn/biCOAzkhMqCLu0R+ntygSwOIBK3biydHS6BGYQBMu9Cz2S8B6r
	 3OVZmgob3oRQzqqGHT8baOovRtDD9i3EwzkkAx8QKWDRBmIpO5u9cweT039r+alyj6w==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1796290385;
	h=MIME-Version:From:To:Message-Id:Subject;
	bh=rRbCfB2TTIPzzzeStV1jqG/LxzcGBSMT+Mw0/IG0SWk=;
	b=Ahm1vnwxKJI5wEiJXfFsZu9n8l8k3mqy5ATGiYV3n2Je+VV95iHN7nOi980xSAn+VjpT
	 tQlQgtoWO20NVFW1v/BjFSNuxdRnSbcBcBKT8bx+zbvoofxGB/uXE4hksIU4x+vE9I+B2
	 +qUInT9yftwrlY1lDZvI/agSl9Q6djS53KeaAckDQvgE/KF9oS0la+W0arF4JqugmCY2u
	 k7rP4RdRj7zZ07D2h6IU8u7Aog7owDAP+ONNR5Gf5a6UPw5w4rFEOwX34l44fBbkup4CV
	 DPzm8xva40wMPf6nq9bgWBQNjhAkOb1tH2VP9bUhwNSPeMBJ0Xuk3puG0Qx71hWRoeA==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	arc=none smtp.remote-ip=45.14.194.44
Received: from webhooks-bot.alsa-project.org (vmi2259423.contaboserver.net
 [45.14.194.44])
	by alsa1.perex.cz (Postfix) with ESMTP id A5878F80602
	for <alsa-devel@alsa-project.org>; Thu,  3 Dec 2026 10:33:04 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz A5878F80602
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
From: GitHub pull_request - opened <github@alsa-project.org>
To: alsa-devel@alsa-project.org
Message-Id: <18edb4966a285e00-webhooks-bot@alsa-project.org>
In-Reply-To: <alsa-project/alsa-ucm-conf/pr/938@alsa-project.org>
References: <alsa-project/alsa-ucm-conf/pr/938@alsa-project.org>
Subject: ucm: add gettext translation catalogs
Date: Thu,  3 Dec 2026 10:33:06 +0100 (CET)
Message-ID-Hash: WBP74ECE7C4IVL4LD7TD3HTMLCON6DWP
X-Message-ID-Hash: WBP74ECE7C4IVL4LD7TD3HTMLCON6DWP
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
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/WBP74ECE7C4IVL4LD7TD3HTMLCON6DWP/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>

alsa-project/alsa-ucm-conf pull request #938 was opened from yeager:

This pull request adds gettext translation infrastructure for UCM presentation comments: a POT template, extraction helper, package guidance, and the complete Swedish catalog.

Depends on alsa-lib PR #544: https://github.com/alsa-project/alsa-lib/pull/544

Validation:
- `msgfmt --check --check-format` passed.
- `l10n-lint --language sv --reference po/alsa-ucm-conf.pot --terminology po/sv.po` reported 0 errors and 0 warnings.

Request URL   : https://github.com/alsa-project/alsa-ucm-conf/pull/938
Patch URL     : https://github.com/alsa-project/alsa-ucm-conf/pull/938.patch
Repository URL: https://github.com/alsa-project/alsa-ucm-conf
