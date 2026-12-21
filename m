Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F681606A31A
	for <alsa-devel@archiver.kernel.org>; Mon, 21 Dec 2026 09:42:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=jsSJhL7u
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id 7D907601FA;
	Mon, 21 Dec 2026 10:42:40 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz 7D907601FA
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1797846170;
	bh=wKIkIQcexUDr+QgTFm0PFO8AKDyn2DvAq1dcRHtDp1k=;
	h=From:To:In-Reply-To:References:Subject:Date:List-Id:List-Archive:
	 List-Help:List-Owner:List-Post:List-Subscribe:List-Unsubscribe:
	 From;
	b=jsSJhL7usv7BhmGJ4zzt9Z8svZyLEKXvbFbxGUYLvO7OWb5xd0l8GD6M5XdHtbYle
	 W+TpsfUYhLj38G8XAcXPzQ/NkD4PnyHhtXah1Dmu5GWSE2W1HEKpZaUxwWUu/n4oQR
	 fDQooDq/lo2ByamzpK6NB9OYamDOjQFlpOjd09vQ=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 33A2EF80612; Mon, 21 Dec 2026 10:42:16 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id D6883F80616;
	Mon, 21 Dec 2026 10:42:16 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id C9651F8053D; Mon, 21 Dec 2026 10:42:11 +0100 (CET)
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Spam-Level: 
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
Authentication-Results: alsa1.perex.cz; arc=none smtp.remote-ip=45.14.194.44
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1797846131;
	b=lku971ky7pT64FBNO15uhqC2e2255dDu6vtYYECKJjlXXs9OmAMCgb+Ngs+UNfal6wTB
	 wEs9wCb+LtOfWkD+ExJAdZpMRJBVIdh4l3lsjtaHjslLOLdDKaZwzOwJXH51yBBMV8NC2
	 nolg/py2bttW3WOeU1XQpkvNchAgL23WuGfISce3wHdo+CY6LC57Jip+jcABsHE+vAFSr
	 xSdoV0tEe28uSBP9gm4gStgzlJ6CEteJrh5La5PRrNsVGN/1YIol92kYuXqpdQcTQ4Ws0
	 acv7PqmaxYW2klPOO0PdeOSsag+fO27nbVfInffQ4PDklEUIaKJYv6MaUZHXigO6FWQ==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1797846131;
	h=MIME-Version:From:To:Message-Id:Subject;
	bh=wKIkIQcexUDr+QgTFm0PFO8AKDyn2DvAq1dcRHtDp1k=;
	b=M139rL3pABTe7EZvEGpgvcACqKLVRMa3XcGDzOjK0gaNM4nAdFVCB0yj2OgMclTjp4sy
	 dNLBp712nxRBgEdbb1IC8ehTWgNS48NYL6wFdGe+PqGcUnqKH5fG5+7dtH6P95vaxdL8d
	 I6a08QS9WDrb15S9f8VvBTkUvXj1cqvBqiMgJH0dDjH7lVKWOZ6tMd56ElHIq5Br8+SzL
	 0daPJal4BEaYKF2tqQVKfePKw6Ew+pi/Vzl9K981VaGvnOTCTR58dZZAqnXH1Ec2rl24g
	 J/WGATTXTzX398bwY7sN5/mPq6GBGLzGYNfibG4oD+Eyd0dyrcW4cS2Nkr3DhPwUlLQ==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	arc=none smtp.remote-ip=45.14.194.44
Received: from webhooks-bot.alsa-project.org (vmi2259423.contaboserver.net
 [45.14.194.44])
	by alsa1.perex.cz (Postfix) with ESMTP id 2621EF80149
	for <alsa-devel@alsa-project.org>; Mon, 21 Dec 2026 10:42:09 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz 2621EF80149
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
From: GitHub pull_request - opened <github@alsa-project.org>
To: alsa-devel@alsa-project.org
Message-Id: <18f33b878cebe900-webhooks-bot@alsa-project.org>
In-Reply-To: <alsa-project/alsa-ucm-conf/pr/968@alsa-project.org>
References: <alsa-project/alsa-ucm-conf/pr/968@alsa-project.org>
Subject: ucm2: sof-soundwire: sn624x: use standard Mic SectionDevice names
Date: Mon, 21 Dec 2026 10:42:11 +0100 (CET)
Message-ID-Hash: 3ZUN7RBEGU4QMRLTHNH5MTIEIC6XZHJU
X-Message-ID-Hash: 3ZUN7RBEGU4QMRLTHNH5MTIEIC6XZHJU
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
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/3ZUN7RBEGU4QMRLTHNH5MTIEIC6XZHJU/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>

alsa-project/alsa-ucm-conf pull request #968 was opened from wangxiaohu2026:

ucm-validator2 requires SectionDevice names from use-case.h. Rename Microphones and Dmic to Mic (headset vs DMIC stay distinct via CapturePriority, JackControl, and PCM device).

Fixes ucm_validate failure on master after #849.

Request URL   : https://github.com/alsa-project/alsa-ucm-conf/pull/968
Patch URL     : https://github.com/alsa-project/alsa-ucm-conf/pull/968.patch
Repository URL: https://github.com/alsa-project/alsa-ucm-conf
