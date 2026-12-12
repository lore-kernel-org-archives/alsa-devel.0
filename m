Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4D8F606A31A
	for <alsa-devel@archiver.kernel.org>; Sat, 12 Dec 2026 22:44:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=S/aO97mq
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id 15015601FA;
	Sat, 12 Dec 2026 23:43:59 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz 15015601FA
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1797115449;
	bh=YWKv9b9aUdUFVrvJnAqXa6WLHnKzE0Qvo78yjdBA6ow=;
	h=From:To:In-Reply-To:References:Subject:Date:List-Id:List-Archive:
	 List-Help:List-Owner:List-Post:List-Subscribe:List-Unsubscribe:
	 From;
	b=S/aO97mqM6uiOHq2+x3FdA83Dyl1v2OyuVzDn0iiTPa0blxTIlvjJZC989uzOjZpz
	 KqQGnf7F2jDsfV+J3bHuMCB6MpWXlHK2Y9ajtgNJVl24RdLWIK49XQRmvNc971K8d0
	 Xg3OyxRBpEKWbLycTzRaKTU7drt7PvCMGFOWPfd4=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id BD27AF804F3; Sat, 12 Dec 2026 23:43:33 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id 1E731F804F3;
	Sat, 12 Dec 2026 23:43:33 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 4FEFCF804B4; Sat, 12 Dec 2026 23:43:27 +0100 (CET)
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Spam-Level: 
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
Authentication-Results: alsa1.perex.cz; arc=none smtp.remote-ip=45.14.194.44
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1797115406;
	b=IiU6SPhXLIu8R4bu50wsMfAK2N9qTDa6JLM5wUKgELGDa29tjtMARB25/mINk2JnBXma
	 jxia4w3wF/MnyT52U1Pkh+woMPBkqm3kkpW8wE4F5yZ5GBzZjZWs639b4NVFvcG3nqm7u
	 b54krZUQHC1OaRcYcuOQAMEi9HJKiFjRCeGZmWsiVziHXdQRGQ4JCzk2qw58OgMWW4Y5/
	 iiz46FCbbhYsOuujVntM5n9N0+alfvjRKOF9253zPj64S9Cn2SHVSdrGpH+FyIaeLRpoH
	 DFlYk61IUAD/YMc+ucTDZxZgwY0y0cnyiK7SE0u1dp9HStmcL1LYfJ1JSN879r0YISA==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1797115406;
	h=MIME-Version:From:To:Message-Id:Subject;
	bh=YWKv9b9aUdUFVrvJnAqXa6WLHnKzE0Qvo78yjdBA6ow=;
	b=ZBxi8tb5iCv89vTPWTml1gnq+Of4/ZTiiffQCjUA0Gy/GIF+VSiMzGB07q/x2VlmHnl0
	 lO7MAg0E9q3AgV4cKyi/vRHhHykyCHgaLG66XbX5oleeEER3oVnbx5RNXUa0bp/ZwbVH/
	 7Ix//SsZa6EmR01ZadMj8nqIyITrW6/qusFMWZ4ZDg/tfp4dnHZfpc/HWXsc0qYy3Uxti
	 Uspk8dYxTuLTwU0TaURDN9Ktm6E+8+dr0xGxI/qkkk7G338NNr6YmovT68oLlSyaE+BpG
	 h6InZUhJxfeTpGpvBeP/c+eWGxbS43cgjUBpsa5IUYtM2sDtmn33vjdAeo0BjpTiBhA==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	arc=none smtp.remote-ip=45.14.194.44
Received: from webhooks-bot.alsa-project.org (vmi2259423.contaboserver.net
 [45.14.194.44])
	by alsa1.perex.cz (Postfix) with ESMTP id 9472AF80424
	for <alsa-devel@alsa-project.org>; Sat, 12 Dec 2026 23:43:24 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz 9472AF80424
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
From: GitHub pull_request - opened <github@alsa-project.org>
To: alsa-devel@alsa-project.org
Message-Id: <18f0a2f067f48400-webhooks-bot@alsa-project.org>
In-Reply-To: <alsa-project/alsa-ucm-conf/pr/953@alsa-project.org>
References: <alsa-project/alsa-ucm-conf/pr/953@alsa-project.org>
Subject: ucm2: Add Creative SoundBlasterX G6 profile
Date: Sat, 12 Dec 2026 23:43:27 +0100 (CET)
Message-ID-Hash: NJQRJHCBVU6B5SFIB4EMS5GL54QBZJIV
X-Message-ID-Hash: NJQRJHCBVU6B5SFIB4EMS5GL54QBZJIV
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
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/NJQRJHCBVU6B5SFIB4EMS5GL54QBZJIV/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>

alsa-project/alsa-ucm-conf pull request #953 was opened from dcatalim:

Add UCM2 profile for the Creative Sound BlasterX G6 (`041e:3256`).

The device uses the same USB Audio Class mixer layout as the Sound Blaster G8 (`Speaker`, `External Mic`, `Line In`, `S/PDIF In`, `What U Hear`, and `PCM Capture Source`).

Tested on live hardware and validated with `ucm-validator`.

Request URL   : https://github.com/alsa-project/alsa-ucm-conf/pull/953
Patch URL     : https://github.com/alsa-project/alsa-ucm-conf/pull/953.patch
Repository URL: https://github.com/alsa-project/alsa-ucm-conf
