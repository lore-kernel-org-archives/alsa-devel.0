Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC11F606A32D
	for <alsa-devel@archiver.kernel.org>; Fri, 18 Dec 2026 21:27:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=WLIQJ9zl
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id 870DF601FA;
	Fri, 18 Dec 2026 22:27:35 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz 870DF601FA
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1797629265;
	bh=SiFvfz/ZToW3zwyjlrp3sLSmTaKBoLF9Q5LF02/TJeY=;
	h=From:To:In-Reply-To:References:Subject:Date:List-Id:List-Archive:
	 List-Help:List-Owner:List-Post:List-Subscribe:List-Unsubscribe:
	 From;
	b=WLIQJ9zlVH9Tk8BY4It8fxV7mZ4m/ly/mQjyLa1TlMMp1FuZGF1w5ZqvKa5TxBDm9
	 XwZAmTGQtE1CzTNyuFalD4FJWa5HAK0hzDpK7kwi+GF62FRU23rXy9DhaBXeeBPQRV
	 8D1TlcBCZJaeKw7gVBYWHyWkUaaSGhaTgOvw55TQ=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 5008FF80624; Fri, 18 Dec 2026 22:27:11 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id E05F2F80621;
	Fri, 18 Dec 2026 22:27:10 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id D9D19F80538; Fri, 18 Dec 2026 22:27:05 +0100 (CET)
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Spam-Level: 
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
Authentication-Results: alsa1.perex.cz; arc=none smtp.remote-ip=45.14.194.44
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1797629225;
	b=qWSRGVyn6UhBaSfQo/GFCma46lN756E0EBNxm5PKLQ+UhcvHRQEBMLaDqWVfttCxfA2a
	 J+wCO+W+1A/KGfnylMIEODfycXGSmiPt8TgZ510VHeMJh8c9G2/XD1DRHKuK8Tb4KaQcT
	 zeJjCnf0LmaIMGRybSWZrFZDbBxJSOIluhAbrpnxCM3qpn6YpeMU33YrxTug+ITx+s13i
	 GDJhj4eyimZ3pGCTx7qqZIE53gr/cwMa5eDd89nwPmzryckGeetrhQtKU/2w1vRSFMFgA
	 xNMKGNldyI3roRs6M4xteU7PSCmcwJ/FipXt4Tbwr6Js1jrA3UF+W9+YWYDz4yL25bQ==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1797629225;
	h=MIME-Version:From:To:Message-Id:Subject;
	bh=SiFvfz/ZToW3zwyjlrp3sLSmTaKBoLF9Q5LF02/TJeY=;
	b=SbMj7WaA3tk+wCmaCdJ5el67qOHaaLGDv0pVuLzA4zyxuWBpnWXKFERhNcpCpHzFq26C
	 o0l7Wwxc/zVvF9uM36l45Ihd/x/aowQb2OnohCOlsMf/U3fF0PBTQmXvRUQw9WniWqP41
	 QSbarCTVTqs5nreudrcE3KJuo8tV1BLATc9+LCvIukqh4VOyb1W6WO755pcA3VXOVZNgZ
	 PuxreDoTfikh2b4wqwIc2XW0N49mJysGod3d7iGsqbhKR9+hPd+letznk4qv5Wm4RjSR+
	 gi/yPq9EaAYM1IfVs3e86FzE7WXO12qIGPfGSQJ3+FisL5sKDO9nduzhInMsxOPBbGA==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	arc=none smtp.remote-ip=45.14.194.44
Received: from webhooks-bot.alsa-project.org (vmi2259423.contaboserver.net
 [45.14.194.44])
	by alsa1.perex.cz (Postfix) with ESMTP id 3B877F80240
	for <alsa-devel@alsa-project.org>; Fri, 18 Dec 2026 22:27:03 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz 3B877F80240
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
From: GitHub pull_request - opened <github@alsa-project.org>
To: alsa-devel@alsa-project.org
Message-Id: <18f2764133910800-webhooks-bot@alsa-project.org>
In-Reply-To: <alsa-project/alsa-ucm-conf/pr/966@alsa-project.org>
References: <alsa-project/alsa-ucm-conf/pr/966@alsa-project.org>
Subject: sof-soundwire: add rt1316/rt713 conflicts
Date: Fri, 18 Dec 2026 22:27:05 +0100 (CET)
Message-ID-Hash: X7PKJVQMW35LNTFE6DISU6QKUCVYVTDZ
X-Message-ID-Hash: X7PKJVQMW35LNTFE6DISU6QKUCVYVTDZ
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
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/X7PKJVQMW35LNTFE6DISU6QKUCVYVTDZ/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>

alsa-project/alsa-ucm-conf pull request #966 was opened from r-burns:

On my Dell Precision 5690, this resolved an issue where audio would briefly play from the speakers before switching to the already-plugged-in headphones.

Request URL   : https://github.com/alsa-project/alsa-ucm-conf/pull/966
Patch URL     : https://github.com/alsa-project/alsa-ucm-conf/pull/966.patch
Repository URL: https://github.com/alsa-project/alsa-ucm-conf
