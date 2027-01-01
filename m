Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9F5E606A31F
	for <alsa-devel@archiver.kernel.org>; Fri,  1 Jan 2027 01:52:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=LuUraAOc
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id 487456020F;
	Fri,  1 Jan 2027 02:52:28 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz 487456020F
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1798768353;
	bh=bgOywqCi5JwGUKTLH6aG73cACl6PaSgdv2lDytsV3uI=;
	h=From:To:In-Reply-To:References:Subject:Date:List-Id:List-Archive:
	 List-Help:List-Owner:List-Post:List-Subscribe:List-Unsubscribe:
	 From;
	b=LuUraAOcgKbVRY/YB7u37KkMfCsE07f8SGYy87Q8ISS/vJdq3dzflqFBexz3SquRN
	 tPgmCV9U3NnJ8qXANOqFBerlr13rRAbymU3NSAeaLKIKzY0P3v3igyGu6/6ZXsg01h
	 9IuBj8f2vczZpSq/t0rw0LsR7xRHOd8CIbg/PQb0=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id DF1D7F805FA; Fri,  1 Jan 2027 02:52:03 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id 9A97DF80609;
	Fri,  1 Jan 2027 02:52:03 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 8ADD8F804F3; Fri,  1 Jan 2027 02:51:58 +0100 (CET)
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Spam-Level: 
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
Authentication-Results: alsa1.perex.cz; arc=none smtp.remote-ip=45.14.194.44
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1798768314;
	b=A0IGlP9jd8G6hBfrWq0yzY7TzA9hy906yQwdm2miDpyt2YlbVr2gQQ0Fdp0FVHJoFk2f
	 lKM3NQofVwwlUu/Awz6GGW5Q2J37jsw8xaMNn8dGiJ8eKo6QXUkL6yZ1nmG+lSi+RHvom
	 CbArrhiXDDEnWljKEwkMrkiu6z+3YiJTqffRl3YqBHsjXOLsAzGqoRLcL0xxx3T8lQb/T
	 AC7E3+WtdmA9+0nIZI0yTwix9iDVynTrTcqSfpCKxlgS4aYpgjyxChZ4HQ5mxEbPHB+Fh
	 QAeTDASwmRJ/xMZRonandJpUdXt3tQ4WXSkTNMuwITslk98uHBtz3E7tI5LFf7hWYZQ==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1798768314;
	h=MIME-Version:From:To:Message-Id:Subject;
	bh=bgOywqCi5JwGUKTLH6aG73cACl6PaSgdv2lDytsV3uI=;
	b=aEXOusA7iJ24aiW1/ueFuNbOTsT7I9WA1RyzdOMMYkr9gs9juV2ZiTp+YJzUVOvU4rah
	 o9l6JyiUnO0oJ/NaNcRzpejE1Pp1tCaeWBZBTYxk84TIptGYK0ixCqWnEEr9Wnw+GyTVA
	 KGbOzu81f05XfSJNKWP9UkMpSG0gD9u5c6KpvQqUtC7vdEDdJ8H6H2LpGIpnGSWmkVo8V
	 0sH0DVyeD+IooO0Dfgyt4yMGorOaPqpFTtoFx3tKxX6VS4PqAH1inQx6sgddU7txCTvrx
	 nkW3iRCCVLwi4uZ5yHplwNzw57rZlxnDLZ5VKADGdLV2EHvlmMsdqg39lviAr0Bzs6A==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	arc=none smtp.remote-ip=45.14.194.44
Received: from webhooks-bot.alsa-project.org (vmi2259423.contaboserver.net
 [45.14.194.44])
	by alsa1.perex.cz (Postfix) with ESMTP id 54FF5F8025A
	for <alsa-devel@alsa-project.org>; Fri,  1 Jan 2027 02:51:53 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz 54FF5F8025A
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
From: GitHub pull_request - edited <github@alsa-project.org>
To: alsa-devel@alsa-project.org
Message-Id: <18f682402b057d00-webhooks-bot@alsa-project.org>
In-Reply-To: <alsa-project/alsa-ucm-conf/pr/986@alsa-project.org>
References: <alsa-project/alsa-ucm-conf/pr/986@alsa-project.org>
Subject: ucm2: USB-Audio: Add ASUS ROG Strix X670E-I Gaming WiFi (ROG Strix
 Hive) profile
Date: Fri,  1 Jan 2027 02:51:58 +0100 (CET)
Message-ID-Hash: GEWK7GAS3JVATZWNWE26VZPLEL2YCT3J
X-Message-ID-Hash: GEWK7GAS3JVATZWNWE26VZPLEL2YCT3J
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
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/GEWK7GAS3JVATZWNWE26VZPLEL2YCT3J/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>

alsa-project/alsa-ucm-conf pull request #986 was edited from Johnex:

Adds `alsa-ucm-conf` UCM2 support for the ASUS ROG Strix X670E-I Gaming WiFi's external USB-connected ROG Strix Hive DAC/amp (`0b05:1a7a`), moving it out of `Realtek/ALC4080` into a dedicated `Asus/ROG-Strix-X670E-I-Hive` profile with `Headphones`, `Mic`, and `SPDIF`.

### Reasons for change
Previously, `0b05:1a7a` was matched by `Realtek/ALC4080` instead of using a dedicated USB audio profile, which caused several issues:
- Mapped microphone capture to `hw:${CardId},2` (non-existent on this hardware; capture is on `hw:${CardId},1`).
- Left `Mic Capture Switch` muted (`off`) by default.
- Relied on `Headphone - Output Jack` and `Mic - Input Jack` controls that stay off on this device, preventing PipeWire/PulseAudio from exposing the `HiFi` profile.

### Changes in This PR
- Moves `0b05:1a7a` out of `Realtek/ALC4080` into `Asus/ROG-Strix-X670E-I-Hive`.
- Maps `Headphones` playback to `hw:${CardId},0`, `Mic` capture to `hw:${CardId},1`, enables `Mic Capture Switch`, and omits the non-functional jack-sense controls.
- Adds `SPDIF` on `hw:${CardId},1` with `EnableSequence` and `DisableSequence` controls toggling `PCM Playback Switch`, index 1 (`numid=16`).

### Validation & Hardware Testing
- Validated UCM configuration with `ucm.py one` (`Headphones`, `Mic`, `SPDIF`) with zero errors.
- Verified `alsaucm` device transitions across `SPDIF`, `Headphones`, and `Mic` states (`numid=16` is `on` for `SPDIF` and `off` for `Headphones` and `Mic`).
- Used a **Sharp MD-MS702 MiniDisc Recorder** as a S/PDIF DAC monitor to verify TOSLINK playback, Bluetooth-to-S/PDIF switching, and levels, everything sounds perfect on Sony WH-1000XM6 over wire.
- Confirmed PipeWire/Vivaldi stream output at 0 dB with no hardware attenuation on the optical path.

### Hardware & State Capture (`alsa-info`)
[alsa-info-rog-strix-x670e-i-hive.txt](https://github.com/user-attachments/files/37066649/alsa-info-rog-strix-x670e-i-hive.txt)

Request URL   : https://github.com/alsa-project/alsa-ucm-conf/pull/986
Patch URL     : https://github.com/alsa-project/alsa-ucm-conf/pull/986.patch
Repository URL: https://github.com/alsa-project/alsa-ucm-conf
