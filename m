Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6039A606A32F
	for <alsa-devel@archiver.kernel.org>; Thu,  3 Dec 2026 09:33:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=jy202Nwd
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id 434DB60306;
	Thu,  3 Dec 2026 10:33:29 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz 434DB60306
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1796290419;
	bh=GceJ6dy3GEBYYcWhJOEUrxc+DQUrp1ZDlGy3w119ius=;
	h=From:To:In-Reply-To:References:Subject:Date:List-Id:List-Archive:
	 List-Help:List-Owner:List-Post:List-Subscribe:List-Unsubscribe:
	 From;
	b=jy202Nwd26RAl0LT3kK8wQs5WSEnJSswOsywhoCyVKIK9WxyspgVdXbfVfkeAZmA/
	 VcqbG5S0HJ97HSxayXAQpJwJWdmPow1by/UuNn1otpjybznC8yq7ahhn8ZvkrWIgVx
	 mVkiiiiVrz8suqQLyqr8zf5PDEPq3HGCB+8ggl8g=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id DEED6F805F8; Thu,  3 Dec 2026 10:33:05 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id 8D023F805EF;
	Thu,  3 Dec 2026 10:33:05 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id D0A16F80552; Thu,  3 Dec 2026 10:32:58 +0100 (CET)
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Spam-Level: 
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
Authentication-Results: alsa1.perex.cz; arc=none smtp.remote-ip=45.14.194.44
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1796290378;
	b=rQD48gQrjDSZgf2qiTmf9y47ukjDFQ3JCYLw4vJ9DXxwlRwocm8UA5eH4aGClg41QyQw
	 5BZyxUJNGI1ZmvqcbOJSjbwKpFw3eF7rLxXmULyzdrFVsqIUfKBdY/pNoUROopZwSC2LS
	 YX/TzCdKBBl34WrMuSE5jQJGRE/iOeGqchL33WR7UWmm+ZbgsnbG9VBRHmCQxYCUgl1Dp
	 ndflzrYnXPinJ7m5nsdq+6jZjAejdqpi/9Q4SWFBiuLWF8vxCytdKXsd2tSsPK8o/cPRy
	 tmmHURLPk2hTxs+SwS/O739Q+tPeV9w7k13tWR6hxbhF9WhURjXoj3VvDATu0CfmSTQ==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1796290378;
	h=MIME-Version:From:To:Message-Id:Subject;
	bh=GceJ6dy3GEBYYcWhJOEUrxc+DQUrp1ZDlGy3w119ius=;
	b=Y9x1eeGj/1v/OjkZT2dc1+Lg9GDw9ovPWJlEZzcGdp7ctcz1FfA872tr0lopF1/70B0C
	 7QQnen04PBMfG5AhbxPlFF8xnp2hbIYqm1QLbbhTbCTG3aGFJGub7dlRwyE0yVynfNDGc
	 wBnr2Auw7FJvTac+z3jVESleWwIGPWLAROTX72GFCY1+9+gtW6eLC+aH1DaenTM1vzg3B
	 wq0/pxAxboUMK5bYZExq/6XN6mIXYWpW9HV2Oblx3Yk2FRi28xNJtfs4+E8E7zvA9pr1R
	 v/4pB1aZ+Mzi0p11plf3eFebCazHJEUz79FW1wv77zTCiDwFSuzh0qZCB64s/5nPykA==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	arc=none smtp.remote-ip=45.14.194.44
Received: from webhooks-bot.alsa-project.org (vmi2259423.contaboserver.net
 [45.14.194.44])
	by alsa1.perex.cz (Postfix) with ESMTP id 168A7F80495
	for <alsa-devel@alsa-project.org>; Thu,  3 Dec 2026 10:32:56 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz 168A7F80495
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
From: GitHub pull_request - opened <github@alsa-project.org>
To: alsa-devel@alsa-project.org
Message-Id: <18edb4948d248b00-webhooks-bot@alsa-project.org>
In-Reply-To: <alsa-project/alsa-lib/pr/544@alsa-project.org>
References: <alsa-project/alsa-lib/pr/544@alsa-project.org>
Subject: ucm: translate user-facing comments
Date: Thu,  3 Dec 2026 10:32:58 +0100 (CET)
Message-ID-Hash: 36EMQDGD6IOLHVEJNVUVRYDWYZIQN42X
X-Message-ID-Hash: 36EMQDGD6IOLHVEJNVUVRYDWYZIQN42X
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
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/36EMQDGD6IOLHVEJNVUVRYDWYZIQN42X/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>

alsa-project/alsa-lib pull request #544 was opened from yeager:

This pull request adds gettext lookup for UCM presentation comments returned through the UCM API. It translates literal comments while preserving UCM runtime substitutions.

Validation:
- `./gitcompile` completed successfully.
- Swedish catalog validation is included in the companion alsa-ucm-conf change.

Request URL   : https://github.com/alsa-project/alsa-lib/pull/544
Patch URL     : https://github.com/alsa-project/alsa-lib/pull/544.patch
Repository URL: https://github.com/alsa-project/alsa-lib
