Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71D8A606A31C
	for <alsa-devel@archiver.kernel.org>; Mon, 30 Nov 2026 10:09:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=SULHznY5
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id 6B646601CF;
	Mon, 30 Nov 2026 11:09:16 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz 6B646601CF
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1796033366;
	bh=YCdF6rSZW6tgWZGDZO975/aSV1DjIMYP5Mnqk4/g/fQ=;
	h=From:To:In-Reply-To:References:Subject:Date:List-Id:List-Archive:
	 List-Help:List-Owner:List-Post:List-Subscribe:List-Unsubscribe:
	 From;
	b=SULHznY5cn611p4MPTRSXXoeLd2DP7bzxs1pmMZZ1ye9h2UKfS1FwmNWUX0rlHOKU
	 xT/LbwPMEt+2kQAbhTBUTbdN48OBdYEhnRxgyq1kSMoBv5foi38R6XDAaOmG2W5vTM
	 rpCy7fLAtusf816xH5ngpmNpVsMpHtj7UETtkyQA=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id BD77DF805FA; Mon, 30 Nov 2026 11:08:54 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id C4820F805FE;
	Mon, 30 Nov 2026 11:08:53 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id B0CA7F8026A; Mon, 30 Nov 2026 11:08:39 +0100 (CET)
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Spam-Level: 
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
Authentication-Results: alsa1.perex.cz; arc=none smtp.remote-ip=45.14.194.44
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1796033318;
	b=GUHyCr9HbYwCw+S3a5zvJFmg2OnpZoqIz2SWXkNBXuxFnd4hzYC5iiNW9rPXi71l9o1/
	 GRlKb/l11upGOKNNcpIucWsJw/Q3ztmEM0HCAwScW3Fu860OccLtrjhJP9pjty8cws3Co
	 Ifpf610BfqAJBaAnh7sYN/t3s4lMqIaeIh45x6vUdWQ3JPh/Z2beXPzvUpwFqq1GyZq6v
	 M8DHMz0MwI1xN/xr1kkzclklUFLRMZ/db6oJ8woo1IkVvzY0IEKLqdXs9CWwFx3GJaYNT
	 +I8SVB9YlfR9SvUtY1pJBMQ3AY33ej4h3UI+4X08wLEeMmjLBv3ch/PiCcDGfhRsPOQ==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1796033318;
	h=MIME-Version:From:To:Message-Id:Subject;
	bh=YCdF6rSZW6tgWZGDZO975/aSV1DjIMYP5Mnqk4/g/fQ=;
	b=FvkRJWd0nPzhPFeXOEu4LR4ZKKMDSHMoV6EiOGbI39kPyLDI1NWsTSBIR+B+ZEy87cpR
	 6bA6SNCKYeSWHamBY8azVKdpZgqmvQQN71pW0htRmf6S0z9ULo9VZVz+qgf3IzEdAR6Yt
	 VbSG8fhD35dzmR0QHsoOcgZb0tIq/F7SvRDEF7LM816B4kzKY05aebZkeuRQ3iREnVCmS
	 C/42nygH/ue6UMTYbt+KCa1rHEwGvy2KvPjUiVsyjiPxGpH4aCwG9q4SyH9OBXzbBi641
	 HwK/FFxqP+Vo+B9NR4qFgeMdoHBmqt7Rg6TU4KTAvWifOHD+jxwDYIVNCVgzwWp6fbQ==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	arc=none smtp.remote-ip=45.14.194.44
Received: from webhooks-bot.alsa-project.org (vmi2259423.contaboserver.net
 [45.14.194.44])
	by alsa1.perex.cz (Postfix) with ESMTP id 352A7F800D2
	for <alsa-devel@alsa-project.org>; Mon, 30 Nov 2026 11:08:36 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz 352A7F800D2
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
From: GitHub pull_request - opened <github@alsa-project.org>
To: alsa-devel@alsa-project.org
Message-Id: <18eccac90477ad00-webhooks-bot@alsa-project.org>
In-Reply-To: <alsa-project/alsa-ucm-conf/pr/933@alsa-project.org>
References: <alsa-project/alsa-ucm-conf/pr/933@alsa-project.org>
Subject: ucm2: MediaTek: mt8894-evk: Add alsa-ucm support
Date: Mon, 30 Nov 2026 11:08:39 +0100 (CET)
Message-ID-Hash: NN6HQSMQIPDDK45RF5DYABGMR72657AL
X-Message-ID-Hash: NN6HQSMQIPDDK45RF5DYABGMR72657AL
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
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/NN6HQSMQIPDDK45RF5DYABGMR72657AL/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>

alsa-project/alsa-ucm-conf pull request #933 was opened from zoran055:

Add alsa-ucm support for the MediaTek mt8894-evk platform. The speaker, DMICs and speaker loopback on the audio board are only exposed when the audio board overlay is loaded.

Request URL   : https://github.com/alsa-project/alsa-ucm-conf/pull/933
Patch URL     : https://github.com/alsa-project/alsa-ucm-conf/pull/933.patch
Repository URL: https://github.com/alsa-project/alsa-ucm-conf
