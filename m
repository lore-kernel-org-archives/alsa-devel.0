Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78C4E606A31C
	for <alsa-devel@archiver.kernel.org>; Mon, 30 Nov 2026 13:16:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=rEvmovyA
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id CBE1A601F9;
	Mon, 30 Nov 2026 14:16:45 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz CBE1A601F9
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1796044615;
	bh=zr8UJ/fb42kiwJBn447CorimzQAlVSJqMIpBB5+ouTM=;
	h=From:To:In-Reply-To:References:Subject:Date:List-Id:List-Archive:
	 List-Help:List-Owner:List-Post:List-Subscribe:List-Unsubscribe:
	 From;
	b=rEvmovyA+dhBBk0R/a+2x+FXg9WIe60cnP1gzcmSQd0IM/hQSxZEMuB/CveV5PScl
	 8z9WbgRFtiy7Wbm7NFP9mdJQ33DQyIlSphiSKZnhf8RxIkbfaUFlVBnS2nxbn2gfMu
	 tdrGkjrpInkbpt4VVlyBIEt72wVc6zBUjzc97pYU=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 91F12F805FB; Mon, 30 Nov 2026 14:16:22 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id 5CFB4F805FB;
	Mon, 30 Nov 2026 14:16:22 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 013C8F8026A; Mon, 30 Nov 2026 14:16:13 +0100 (CET)
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Spam-Level: 
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
Authentication-Results: alsa1.perex.cz; arc=none smtp.remote-ip=45.14.194.44
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1796044572;
	b=CB42r8hiEKWSTz1L43kx3B7JaMReII/29EaZouI98Dn4BO12yXe5iocVjiX8nzpC2FwH
	 oPHpWfHnhjbus31qeP/gt8xr1aMArk0+KloYmxotf+2XU8jBsDqD+3nCE4FYdPjRxQGou
	 xrqu9gr+OHfoL7ZiofUfShIdfMUhHwrFDfRfv0dWC4lcC9h88VvntsSu5Fh/PBX8erJOS
	 FQ6CWHCMBEBMoIUNAcn/X1EO242ru3Ho4hmNmbvMzXdawjdh3v1AObqzEOheEyWP/uZq+
	 CHBE41Zwb+otLMkybOdHL6+iXY2Cq2Zzkvj42tAr7mHGGnON3s7mSQbSunS0lBgsdcA==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1796044572;
	h=MIME-Version:From:To:Message-Id:Subject;
	bh=zr8UJ/fb42kiwJBn447CorimzQAlVSJqMIpBB5+ouTM=;
	b=dwEwAA8Tyjd/yJUCv1NM9shEYJQW1i8ZcXpxChd551sy2gJwVWevo5DK+VUXJI7oDOUZ
	 Ef+Jb27XfwieJ+9gO/j5vtBwCjtGQ1N1wth62eyHebcEzxzD7ttW0caFYBhP0iiB8Awd6
	 6geha17YPhFUjFyxcK8GlIWypG+9tQzxM9tcPB8NnxopbeQ7CZy7ttZO47EaVv09e864J
	 oQUt081kYgAulUXYpflKV42GxTKvt9P94YioGclwj1LOAVVntUxo7yEnNd+kjXokntEJF
	 xTd2WHEcZjLmg/iSoM7IxSEsWV4ojEh+Mp1Xoqa1pzDRo9NSzdTL5w7FzgZYU3Bkp0A==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	arc=none smtp.remote-ip=45.14.194.44
Received: from webhooks-bot.alsa-project.org (vmi2259423.contaboserver.net
 [45.14.194.44])
	by alsa1.perex.cz (Postfix) with ESMTP id 1EE54F8021D
	for <alsa-devel@alsa-project.org>; Mon, 30 Nov 2026 14:16:10 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz 1EE54F8021D
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
From: GitHub issues - opened <github@alsa-project.org>
To: alsa-devel@alsa-project.org
Message-Id: <18ecd5052b055d00-webhooks-bot@alsa-project.org>
In-Reply-To: <18ecd5052afb5c00-webhooks-bot@alsa-project.org>
References: <18ecd5052afb5c00-webhooks-bot@alsa-project.org>
Subject: Question: Any plans to cut a new release tag soon?
Date: Mon, 30 Nov 2026 14:16:13 +0100 (CET)
Message-ID-Hash: CO3U2D44R7VXFSNTTRUFPWIP2AJUEF4W
X-Message-ID-Hash: CO3U2D44R7VXFSNTTRUFPWIP2AJUEF4W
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
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/CO3U2D44R7VXFSNTTRUFPWIP2AJUEF4W/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>

alsa-project/alsa-lib issue #543 was opened from mamccorm:

Hi there.

The last release tag for the project (1.2.16.1), was created back in June. Are there any plans or timelines for the next release / patch release? There are a number of CVE fixes, [including this one](https://github.com/alsa-project/alsa-lib/pull/509), merged to main but still unreleased.

Issue URL     : https://github.com/alsa-project/alsa-lib/issues/543
Repository URL: https://github.com/alsa-project/alsa-lib
