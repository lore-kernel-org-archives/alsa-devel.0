Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40D0D606A686
	for <alsa-devel@archiver.kernel.org>; Thu, 31 Dec 2026 21:33:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=SmIS+ZD5
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id BB1096020A;
	Thu, 31 Dec 2026 22:33:12 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz BB1096020A
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1798752797;
	bh=xbuSGiI0qK40qosRTglQPKsUEg592crcGfErJ/JJ9Gs=;
	h=From:To:In-Reply-To:References:Subject:Date:List-Id:List-Archive:
	 List-Help:List-Owner:List-Post:List-Subscribe:List-Unsubscribe:
	 From;
	b=SmIS+ZD5zuNJCJuKl2/pnQb6b4rA4zLv0NCOzlbs4EhAs49ylMONZHxZTTiiqPc/z
	 a6IHpwJJKanFEsqL5+ZCQnL5dQ64yJpwWEgE6DZ377enTQwEH+MytQlUlgBlXMaa7s
	 g6+Qu62EFa/po8A6kAldRMNqSk7oQS7aghZSqKEU=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id EA92DF80606; Thu, 31 Dec 2026 22:32:48 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id 95F5DF80603;
	Thu, 31 Dec 2026 22:32:48 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 42614F8053D; Thu, 31 Dec 2026 22:32:43 +0100 (CET)
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Spam-Level: 
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
Authentication-Results: alsa1.perex.cz; arc=none smtp.remote-ip=45.14.194.44
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1798752758;
	b=W5+cBTzRGq/GF5tdTz5BjvCt8wbCQpwN5edyyMNoqCwSEEGZxx7DEl+08thQRQUZQAwF
	 gpg0fbFIDZI6dKXId58db+PXaU5fQue9YLDOj68B8tbYG6pQXGI/I5glw+efDdlZ5OmNx
	 12OW8b5GIBIwPbCa8SafC3j8NDxx7mSb0JL++CKLkXfWR8bSgxOWBYUe8GdTOqzgexMJs
	 4EV/si6yTQAg+0pHICFXOyYXOoB/8kHHNwGfdMVAB0WJoD8Fg0LgLiXueAJIK10pAY3fF
	 lZTUZrUCJQJFlB6eW5lf8jS1IV+mRXO4A4x+fDpauaawJQB7ml5SOdpolMdfygJYInQ==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1798752758;
	h=MIME-Version:From:To:Message-Id:Subject;
	bh=xbuSGiI0qK40qosRTglQPKsUEg592crcGfErJ/JJ9Gs=;
	b=eAbTJPL9b6Onf1JX6cFiNgWIW4b+9dZ+aYCrIeGb5w7wXkHygF2o6SV21VMX4SQTXD1+
	 Un+TO2c5LfGhT0JBTyv0J3ncuafoSNNvtGR5YZT91MynxjhXYLvDisDV5WQ4oX4SvOYw4
	 eBkanJpwjtSn9ImWx+weDlm1gLYHdcrE0LmfcLUVQ7lz6cRYTOnJXvG8eulsvTSHlC+q9
	 7o5n2YLX33vACtIqMv+Z1o3rMhbWazmrRUP83yx0FFiSZ95Wf+5d3mzC4DHQLTQm9VJEs
	 71C6E/BnsHwozLjbKl1K3Epnq4dvdTsVjrMVZB1C2+VQjIHKOzkW1hNPMyYIpXckJDg==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	arc=none smtp.remote-ip=45.14.194.44
Received: from webhooks-bot.alsa-project.org (vmi2259423.contaboserver.net
 [45.14.194.44])
	by alsa1.perex.cz (Postfix) with ESMTP id DE115F8007E
	for <alsa-devel@alsa-project.org>; Thu, 31 Dec 2026 22:32:37 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz DE115F8007E
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
From: GitHub pull_request - edited <github@alsa-project.org>
To: alsa-devel@alsa-project.org
Message-Id: <18f6741a34bfe500-webhooks-bot@alsa-project.org>
In-Reply-To: <alsa-project/alsa-ucm-conf/pr/986@alsa-project.org>
References: <alsa-project/alsa-ucm-conf/pr/986@alsa-project.org>
Subject: ucm2: USB-Audio: Add ASUS ROG Strix X670E-I Gaming WiFi (ROG Strix
 Hive) profile
Date: Thu, 31 Dec 2026 22:32:43 +0100 (CET)
Message-ID-Hash: E6NXFJBPILZGTFOIY5E4BTACZWAPSKK5
X-Message-ID-Hash: E6NXFJBPILZGTFOIY5E4BTACZWAPSKK5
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
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/E6NXFJBPILZGTFOIY5E4BTACZWAPSKK5/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>

alsa-project/alsa-ucm-conf pull request #986 was edited from Johnex:

The ASUS ROG Strix X670E-I Gaming WiFi uses the external USB-connected **ROG Strix Hive** DAC/amp (`0b05:1a7a`) instead of an onboard Realtek ALC4080 codec.

Previously, `0b05:1a7a` was matched by `Realtek/ALC4080`, which:
- Mapped the microphone input to `hw:${CardId},2` (non-existent on this device; capture is on `hw:${CardId},1`).
- Left `'Mic Capture Switch'` muted (`off`) by default.
- Relied on `'Headphone - Output Jack'` and `'Mic - Input Jack'` controls that remain `off` on this hardware, preventing PipeWire/PulseAudio from exposing the `HiFi` profile.

This patch moves `0b05:1a7a` out of `Realtek/ALC4080` and adds a dedicated `Asus/ROG-Strix-X670E-I-Hive` profile that maps playback to `hw:${CardId},0`, maps capture to `hw:${CardId},1`, enables `'Mic Capture Switch'`, and omits the non-functional jack-sense controls. Verified with `ucm.py` and tested on hardware.

**Hardware dump (`alsa-info.sh`):** [alsa-info-rog-strix-x670e-i-hive.txt](https://github.com/user-attachments/files/37033411/alsa-info-rog-strix-x670e-i-hive.txt)

Request URL   : https://github.com/alsa-project/alsa-ucm-conf/pull/986
Patch URL     : https://github.com/alsa-project/alsa-ucm-conf/pull/986.patch
Repository URL: https://github.com/alsa-project/alsa-ucm-conf
