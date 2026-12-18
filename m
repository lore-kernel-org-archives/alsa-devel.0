Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69CA8606A32D
	for <alsa-devel@archiver.kernel.org>; Fri, 18 Dec 2026 08:41:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=Kyoml85t
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id 32087601F9;
	Fri, 18 Dec 2026 09:41:06 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz 32087601F9
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1797583276;
	bh=pg+8coI0OJWUR7fsb5woZ6VQz7NnDJfy7NHKiYGj6L8=;
	h=From:To:In-Reply-To:References:Subject:Date:List-Id:List-Archive:
	 List-Help:List-Owner:List-Post:List-Subscribe:List-Unsubscribe:
	 From;
	b=Kyoml85tznjvUUBxDALfB7i5DFz4alaB6kHTPBO4dXpNofChHoMV+fhLV9ZX04Owr
	 UqVWp2bAIBtVEWGaxtCKeorPSpBFOftqSgXHGXl1oZ8bUg+h4MyS5wIJ2aXTZBcTtT
	 J2EXIwj6R/Pe4jQG5o4mjRqx8EBV3t8IiuwKm+qw=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 2D72EF8061A; Fri, 18 Dec 2026 09:40:39 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id ED9E7F80613;
	Fri, 18 Dec 2026 09:40:38 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id BD538F80538; Fri, 18 Dec 2026 09:40:33 +0100 (CET)
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Spam-Level: 
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
Authentication-Results: alsa1.perex.cz; arc=none smtp.remote-ip=45.14.194.44
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1797583233;
	b=pU9/uAcXD30idfChtubXrZTdYz/2zAJ3RpRxGzZaWzFWCTCfuxS137OD43bTyqyo/Xyd
	 s9NCYvXKc/9mC8ylh1fBeEPh+tBbzXTVwHMZLfsXVBqNczgqYleon7NqNDv85gsUMd8pm
	 GY0pqF5jRUOgMZ25EyRXRKXZL4byRModjtE/bGLtsD6AatShqDB13WifRTJGnAvDO8Yxn
	 OSVUtugV7Q/tgqMKynxbwtnFzMzUiQIThtDVNdIcHuQFVtxpLkeBIG1k058l5Imr+l09z
	 3y7QyRqmoIA/iGYN8UF6ubwk5P6KQzkpUG6vnsYRPn7UGbqt1tAiAN9LtKi4DqBaWsw==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1797583233;
	h=MIME-Version:From:To:Message-Id:Subject;
	bh=pg+8coI0OJWUR7fsb5woZ6VQz7NnDJfy7NHKiYGj6L8=;
	b=ckuhzLgMH+TYw6DXuuX97pXg3xWDIxhWIzuFun5fBBq8tslQ2oz7Vr+SlpO9MZYTNQhs
	 LSfzSkWAJhzPDMvtZ/JGzg9bR+AL3F//nQECfkNIEhXXuk8G2J25BKR1kf68TbZzB8m9g
	 WJ19VF8tBLM7hQeJi3VBrecNqtmwVPN5E8NzztO/pDtzRlmKHzNohpE2fxfHSuM44Kruy
	 n+A8n0HgDtyAjaU+8aPhA0z0IVihkzN5J4+umrl/cuYXJ2HAwPbVsm9mxsr/TC1Hw/OM9
	 tk35iK4YafmB32cx57be+M7KuP8c31R0vN78Yl3k64Kdz6aev/QdPsG44AahdO+vFtQ==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	arc=none smtp.remote-ip=45.14.194.44
Received: from webhooks-bot.alsa-project.org (vmi2259423.contaboserver.net
 [45.14.194.44])
	by alsa1.perex.cz (Postfix) with ESMTP id 408C0F8016D
	for <alsa-devel@alsa-project.org>; Fri, 18 Dec 2026 09:40:31 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz 408C0F8016D
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
From: GitHub pull_request - opened <github@alsa-project.org>
To: alsa-devel@alsa-project.org
Message-Id: <18f24c6ce46a9800-webhooks-bot@alsa-project.org>
In-Reply-To: <alsa-project/alsa-ucm-conf/pr/963@alsa-project.org>
References: <alsa-project/alsa-ucm-conf/pr/963@alsa-project.org>
Subject: ucm2: Qualcomm: msm8937: add Motorola Moto G5S (montana)
 configuration
Date: Fri, 18 Dec 2026 09:40:33 +0100 (CET)
Message-ID-Hash: BWZQN3FJ3PSEDZFLXJXGTMI54Y3XY6AA
X-Message-ID-Hash: BWZQN3FJ3PSEDZFLXJXGTMI54Y3XY6AA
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
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/BWZQN3FJ3PSEDZFLXJXGTMI54Y3XY6AA/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>

alsa-project/alsa-ucm-conf pull request #963 was opened from devopnem:

Add UCM2 configuration for Motorola Moto G5S (MSM8937, PM8937 internal codec, CS35L35 speaker amp).

Tested on hardware with mainline Linux 7.4 (HiFi playback/capture and voice calls) and checked with ucm-validator / ucm-validator2.

alsa-info output attached
[moto-montana-alsa-info.txt](https://github.com/user-attachments/files/36538336/moto-montana-alsa-info.txt)

Request URL   : https://github.com/alsa-project/alsa-ucm-conf/pull/963
Patch URL     : https://github.com/alsa-project/alsa-ucm-conf/pull/963.patch
Repository URL: https://github.com/alsa-project/alsa-ucm-conf
