Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0249606A32D
	for <alsa-devel@archiver.kernel.org>; Fri, 18 Dec 2026 11:24:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=TKjL4szv
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id D791D601FF;
	Fri, 18 Dec 2026 12:24:15 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz D791D601FF
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1797593065;
	bh=kRXsasgnWBPyEtjtNgJ/pCPd8YxDcGwQwEt8FsWQgvc=;
	h=From:To:In-Reply-To:References:Subject:Date:List-Id:List-Archive:
	 List-Help:List-Owner:List-Post:List-Subscribe:List-Unsubscribe:
	 From;
	b=TKjL4szve6JkTX6c+f7FjiYUW32SkLLXMyXiw5kxshqI/JoIkWZoy/42x93HUDCke
	 TiJcPeOrqt7rdvTW7P80JIPpgfosOc+Sgb0YiXmQSyXuozUMMnbYD4BbeSHp+yZ7M8
	 BkIFyjr1Nn7eD+jNG/wl2PKAbidMzSi0/ugw6ZSg=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id E4F0BF80621; Fri, 18 Dec 2026 12:23:51 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id A7688F80617;
	Fri, 18 Dec 2026 12:23:51 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 9DD5FF80538; Fri, 18 Dec 2026 12:23:46 +0100 (CET)
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Spam-Level: 
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
Authentication-Results: alsa1.perex.cz; arc=none smtp.remote-ip=45.14.194.44
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1797593026;
	b=E5TY4GNBcSLojnSo/t2ujV+pXW43SxNNNLfegEuJ+z3twhcQAadLzQFifd5jUlQ52QoJ
	 gcjRTO/7sVhvVpzCqUvWDWIRsAZpwX/2u4fLUI4Y3QMBxWomiYxxvVIj2zkI5trINgzMC
	 gL1VMYU72eKn6NWvAYVQjCbkeo8ETaxOPKwBzO3hkahPRgS1UKptaCIW0J9SMI5E01Ckb
	 hUaTDQRYVBaZhuJM4D0iqaWPvzrHez9XH2dII6wLYJMIxeC9F8xC4HrbXNJcgovDW6ZHQ
	 dO7n+a0HCa4wtOoYNIVFsFHRcnwNf7D2+ucKnhzrAoacD4H/Di6FhygqCbtrthOxomg==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1797593026;
	h=MIME-Version:From:To:Message-Id:Subject;
	bh=kRXsasgnWBPyEtjtNgJ/pCPd8YxDcGwQwEt8FsWQgvc=;
	b=LdAZuSQS4ygTsKqSQip93NmGsEUUgjcq2Nb0eHqaD/jQ2yVMncpsDICNSDQp8hiqTPKk
	 hgw3Bl8r1fTKvGVn+wNHI4F5pzss0QDOy/hBfolQABIGG4muiSHc/cacdfsF7SyT+SHUG
	 tH+Is/1frWS4R9KoQzMDn/2gMhRaeVi9Tp6vkQyBkuUg08j5BKqCLN4pLT1Qnh3rKMv75
	 LxfT9Z25eooI28ZmVpAWof77jXgXRj8/IzhLvC+JlTKpNBMvInmwS569iEnzqzFYeOaCk
	 vRslbSoThyzgYghd480KLYvutzD9SZkaYdMMmXq6tNhzsDHQ3YocLj1X76p0maqCRCA==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	arc=none smtp.remote-ip=45.14.194.44
Received: from webhooks-bot.alsa-project.org (vmi2259423.contaboserver.net
 [45.14.194.44])
	by alsa1.perex.cz (Postfix) with ESMTP id 128DDF80073
	for <alsa-devel@alsa-project.org>; Fri, 18 Dec 2026 12:23:44 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz 128DDF80073
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
From: GitHub pull_request - opened <github@alsa-project.org>
To: alsa-devel@alsa-project.org
Message-Id: <18f25554f1135000-webhooks-bot@alsa-project.org>
In-Reply-To: <alsa-project/alsa-ucm-conf/pr/965@alsa-project.org>
References: <alsa-project/alsa-ucm-conf/pr/965@alsa-project.org>
Subject: sof-soundwire: cs42l45: Clear sidetone path mixer
Date: Fri, 18 Dec 2026 12:23:46 +0100 (CET)
Message-ID-Hash: 7YZPYRB7PZVRN2DZM7IIN4QVZEKOV7T7
X-Message-ID-Hash: 7YZPYRB7PZVRN2DZM7IIN4QVZEKOV7T7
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
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/7YZPYRB7PZVRN2DZM7IIN4QVZEKOV7T7/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>

alsa-project/alsa-ucm-conf pull request #965 was opened from charleskeepax:

The sidetone path on the cs42l45 defaults to on, this will create a valid route between the headphone microphones and the headphone speakers keeping the codec powered up. As the sidetone is not currently used clear the mixer to allow the path to power up and down correctly.

Request URL   : https://github.com/alsa-project/alsa-ucm-conf/pull/965
Patch URL     : https://github.com/alsa-project/alsa-ucm-conf/pull/965.patch
Repository URL: https://github.com/alsa-project/alsa-ucm-conf
