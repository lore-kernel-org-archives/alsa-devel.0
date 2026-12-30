Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 398F8606A6A1
	for <alsa-devel@archiver.kernel.org>; Wed, 30 Dec 2026 15:18:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=StK+vqwD
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id 02B62601FC;
	Wed, 30 Dec 2026 16:18:39 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz 02B62601FC
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1798643924;
	bh=q5DUcywsyiI37vT6YIwrRc9jqVwd5ervktPwlkfD0CU=;
	h=From:To:In-Reply-To:References:Subject:Date:List-Id:List-Archive:
	 List-Help:List-Owner:List-Post:List-Subscribe:List-Unsubscribe:
	 From;
	b=StK+vqwDrWufdkDciRB48ztPTd+yEs/XbqOD6ZZv01Fb8M6pyoCFcSpxTz2PaWQUk
	 LEyfKwPNbL3XmFFWTwlXQk6POkjgFnCMDzjbjMOxL1pwr+Tc2IoLfgU3ZOLP/28rLF
	 xjyE1BKuKT1+rK44A02WVnkubW71ctbWNMnwNOnE=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 323BDF805F9; Wed, 30 Dec 2026 16:18:14 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id 0E4DAF805EE;
	Wed, 30 Dec 2026 16:18:14 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id ED14AF80571; Wed, 30 Dec 2026 16:18:09 +0100 (CET)
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Spam-Level: 
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
Authentication-Results: alsa1.perex.cz; arc=none smtp.remote-ip=45.14.194.44
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1798643889;
	b=hStm9KlvaOw7zsWRqyUCIq3gNbnaRB2sHPD2mJ+o9WhC+dmaKXpJTLCUYlwCTMyl0cTW
	 tl6Qt838vyn9WFvhk/+CNgPXnJNV1fXb0QYupc0Spukt64CP0fjOxgmIJdwqarG2G17iQ
	 uo+WmYGzr2XtCYMyRDmbEHg0WfmiXqD94edQXN1xso1TNOicOruZfU0XNU52TPi+FMxOq
	 gG8D35M2Pq4uUm4Ld15sDaKLPjtFnNtxUtBXEhltigwqCxkb/m5cRJJZ8JzKxJKtpwluD
	 4O27UezzcWlEfbrQICScsNdrlb9L8/XW9uUwvbAhRFD38DEb05hyJLLZ5w8iAzSqEvg==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1798643889;
	h=MIME-Version:From:To:Message-Id:Subject;
	bh=q5DUcywsyiI37vT6YIwrRc9jqVwd5ervktPwlkfD0CU=;
	b=PvVcRZArL+Z88vYapQK6h4oznSRag9TIh2cv5WjBl2Ygvxbjdcw8Dg02QrUoCqE21xQ4
	 9S29yuoBwonQEzqWV/sHMN9wpayls0R4O1XAdcCcFZur7zzhgEFhrSd3JekIHY4zmilzp
	 RD0x/IUPuidGw0gEilkU+JrQ3AUW1Ww+vlGrYsQ4GcebU34iW1Acj04sDRdtDwntChIpV
	 WGtfCzd4pFAG8GvCx9dPwglpPyY1rKiXpClgGa69/W0rZjLAIHYFTLe+adxkuD2CQYym+
	 fpvejD96QQ7fnZc5heS7DLFVWwu3kPpiDSrZjrubI1biyLD40P69gN1OrI/8J/n9r2g==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	arc=none smtp.remote-ip=45.14.194.44
Received: from webhooks-bot.alsa-project.org (vmi2259423.contaboserver.net
 [45.14.194.44])
	by alsa1.perex.cz (Postfix) with ESMTP id 78F12F80095
	for <alsa-devel@alsa-project.org>; Wed, 30 Dec 2026 16:18:08 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz 78F12F80095
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
From: GitHub issues - opened <github@alsa-project.org>
To: alsa-devel@alsa-project.org
Message-Id: <18f611162c001c00-webhooks-bot@alsa-project.org>
In-Reply-To: <18f611162bf91600-webhooks-bot@alsa-project.org>
References: <18f611162bf91600-webhooks-bot@alsa-project.org>
Subject: New tagged release request
Date: Wed, 30 Dec 2026 16:18:09 +0100 (CET)
Message-ID-Hash: 5JXIWHOGDLV4KIFE6D3Y5G2NR4AKGHKZ
X-Message-ID-Hash: 5JXIWHOGDLV4KIFE6D3Y5G2NR4AKGHKZ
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
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/5JXIWHOGDLV4KIFE6D3Y5G2NR4AKGHKZ/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>

alsa-project/alsa-ucm-conf issue #984 was opened from gagath:

Hello,

Since the last tagged release 1.2.16.1 in June there has been 409 commits added without a new tag. I was not able to see a release pattern for the previous tags so I am kindly opening this issue. As we now have the [release dates of the next Debian forky](https://lists.debian.org/debian-devel-announce/2026/12/msg00005.html) and they are arriving soon (freeze in April 2027), could you consider releasing a new tag?

I am planning to update the version in Debian to have the latest hardware support before the forky release happens, and having an upstream tag would avoid us to use the git HEAD and date like `1.2.16.1+git20260130`. Thanks!

Issue URL     : https://github.com/alsa-project/alsa-ucm-conf/issues/984
Repository URL: https://github.com/alsa-project/alsa-ucm-conf
