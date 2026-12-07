Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ACB6B606A31D
	for <alsa-devel@archiver.kernel.org>; Mon,  7 Dec 2026 09:12:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=RV4wzHkC
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id 2823260334;
	Mon,  7 Dec 2026 10:12:43 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz 2823260334
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1796634773;
	bh=LBudsR9p2l146q4rswY/coPK/PMFWStFYECQCoDG4vE=;
	h=From:To:In-Reply-To:References:Subject:Date:List-Id:List-Archive:
	 List-Help:List-Owner:List-Post:List-Subscribe:List-Unsubscribe:
	 From;
	b=RV4wzHkC1rAHGiFwvCTELIeK4Mu+HqWZFn6r98mzNWgQLBr5yBpJLi1rhzIOPP0P+
	 AN3AdtZbz8QAHpnB9IK+/XPPgPJd5Xj6yf8eRdT4iKRi7fJag7vhxvDnVSTCVDuhuw
	 meUvhuXKHEPkuovdEdXarlvJSOyuzwOrSgBPIr7s=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 36178F80606; Mon,  7 Dec 2026 08:55:17 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id 9823CF80609;
	Mon,  7 Dec 2026 08:55:17 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id E3E44F80606; Mon,  7 Dec 2026 08:55:10 +0100 (CET)
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Spam-Level: 
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
Authentication-Results: alsa1.perex.cz; arc=none smtp.remote-ip=45.14.194.44
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1796630109;
	b=IWxHGzRnc5l4pAL2eRtRCGj2xFun/mOkbCUI7I2EVQHcaa3VfLeIoVHsoO8ZURTyi1HK
	 +ctuA+Rr34NOyOGiMeSo4KJDxTQZzl+uXJQNj8mX3r9ZwXP102FfIWKH5D9f1AyngAhCN
	 3TcxoKMmCVHVKH4OMzXOPnvNg+tqdsRpYHdA90jarM9NGsw2U8t7eHi2Inbwfz/xtZMIk
	 wx4hWipyrz+t3LScpyfjzxownPowa/jCsGGUlUyBhSMGf/S4T2FGEF36YWGr1p3TLjsyR
	 RyXYucq7NiiXU3bw6rOtJ/C8/vfZpvp3T5JT76V0YQotFi/abOWUlBlYyRPAOdiqVog==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1796630109;
	h=MIME-Version:From:To:Message-Id:Subject;
	bh=LBudsR9p2l146q4rswY/coPK/PMFWStFYECQCoDG4vE=;
	b=d5+ZJqKfcaG5DLT0eeK1LLxJYTi8nS1KHC6MyUxNqsHWYfmofcULlb8ksp6i/zqXz3Xs
	 9h/qm0Fot3TsYRJSkmEYfzfP+kXgJYv0ATKYAqSatMgQ3/pvJAHrv5KpZ6lKMacjDt8vt
	 0CdanTSSb5C6PdycGMe3z3lfxnR2KYT/Gger0gdS8O2Ccn63Kw0gdAHtDd6nFDyAnaBRv
	 ydiSA3Af86l4iicTAp6HUUgdhcyyyZ9PO+1m5jhs3s8VaxeSHRyscyJMOi9w15bwmCKQ0
	 dFRmP/r7afhRr2zwM76SmoOOpW7LrbIbtyLWBDsU1lTDL3Il1pOi521ZRJNpTS6QkSg==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	arc=none smtp.remote-ip=45.14.194.44
Received: from webhooks-bot.alsa-project.org (vmi2259423.contaboserver.net
 [45.14.194.44])
	by alsa1.perex.cz (Postfix) with ESMTP id BCB4AF80604
	for <alsa-devel@alsa-project.org>; Mon,  7 Dec 2026 08:55:08 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz BCB4AF80604
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
From: GitHub pull_request - edited <github@alsa-project.org>
To: alsa-devel@alsa-project.org
Message-Id: <18eee9909f62b400-webhooks-bot@alsa-project.org>
In-Reply-To: <alsa-project/alsa-ucm-conf/pr/924@alsa-project.org>
References: <alsa-project/alsa-ucm-conf/pr/924@alsa-project.org>
Subject: USB-Audio: Creative: Add Sound Blaster Audigy Fx Pro profile
Date: Mon,  7 Dec 2026 08:55:10 +0100 (CET)
Message-ID-Hash: UIR36TW44Y6343XNNE4MQYYITT2GBQAZ
X-Message-ID-Hash: UIR36TW44Y6343XNNE4MQYYITT2GBQAZ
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
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/UIR36TW44Y6343XNNE4MQYYITT2GBQAZ/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>

alsa-project/alsa-ucm-conf pull request #924 was edited from galpar:

Add a UCM2 profile for the Creative Sound Blaster Audigy Fx Pro (041e:32b7):

Outputs: Rear Speakers (HiFi 2.0 / 5.1 / 7.1 on hw:X,0), Rear Headphones (HiFi 2.0 on hw:X,0), Front Panel Headphones (hw:X,1), and Optical S/PDIF (hw:X,2).
Inputs: Rear Microphone & Rear Line Input (hw:X,1), Front Panel Microphone (hw:X,0).

Integrates with the kernel mixer controls (Rear Output Mode, Rear Input Mode, Rear Mic Boost Volume).
[audigy-fx-pro-alsa-info.txt](https://github.com/user-attachments/files/35282217/audigy-fx-pro-alsa-info.txt)

Related kernel patch: https://lore.kernel.org/all/20261207-audigy-fx-pro-quirk-v1-1-ecfea023d3ac@proton.me/

Request URL   : https://github.com/alsa-project/alsa-ucm-conf/pull/924
Patch URL     : https://github.com/alsa-project/alsa-ucm-conf/pull/924.patch
Repository URL: https://github.com/alsa-project/alsa-ucm-conf
