Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6AD0D606A31D
	for <alsa-devel@archiver.kernel.org>; Sun, 13 Dec 2026 23:08:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=ibfGhD/J
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id 7B778601F7;
	Mon, 14 Dec 2026 00:08:25 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz 7B778601F7
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1797203315;
	bh=TUvF447RnzpQNk+A1mCTphZYknmgxWe5giAdqFRM/+M=;
	h=From:To:In-Reply-To:References:Subject:Date:List-Id:List-Archive:
	 List-Help:List-Owner:List-Post:List-Subscribe:List-Unsubscribe:
	 From;
	b=ibfGhD/JEp6ncwvI0tBjKDZlXEIS0onFLV6mbOvzT4UYa7Un0/pwHO7dbDkT2W/zx
	 DGMRbkfpQKRnAazZ33Umk5Of62BHyvYL3zsN+tF1qf3fyEW4v8OOGfzQXUGAuxEDlh
	 hjbBXsISydLehdRY1ww+8pxmT+ne84Qd7Da/P3Ao=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id EC48FF806BC; Mon, 14 Dec 2026 00:08:01 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id 48E12F806BC;
	Mon, 14 Dec 2026 00:08:01 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 06166F80580; Mon, 14 Dec 2026 00:07:56 +0100 (CET)
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Spam-Level: 
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
Authentication-Results: alsa1.perex.cz; arc=none smtp.remote-ip=45.14.194.44
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1797203275;
	b=cX8RgnnFUCAfZWuFnKF8eIWMiL3z+t3cawBLBra/aYQuOvDOULYW0MMwvnyrno48EcGh
	 gtEptivZTz2t+XkLwhoi/LPwI7aTSLr9ijXdqcGNWr6cg/qKpISMboOSCLPqysj3EEQ/l
	 IoB6l5wEnr4zjbRCMDtVUbLaHNQjBpf9wQaAkwdSiHR7yBqUOvBmASBHrj/m4+eZpFQ3Z
	 MDm8cJXRj7kuyh4OTM1L/E45ST7D0whswqjszE2clUK2/GKUMD/wCg/L+1rEu8YREQSPf
	 AQqsW3VOLxHZoBUXJ127d11qWHu48WVfaIbFW77hyf3GpgVDKxaz66Ug65EuVJxHtKA==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1797203275;
	h=MIME-Version:From:To:Message-Id:Subject;
	bh=TUvF447RnzpQNk+A1mCTphZYknmgxWe5giAdqFRM/+M=;
	b=eIXDqw3I9SNxcUsLoryrfjwJOk5+ngpPdEEubhi8vPnQTUSQvMVKtRK6UqrP5Et7JG3c
	 WYpN1Bt1/8jiY5m8nwYfIYaLp7uwxYQh3ejSiI0wNhJ5YFidDYTWQPCs/Rzx5iu41yLFd
	 ophCX/BYI5ieUfshna16Ae96O02B7WcwytaetMDGwJeJDtENKJvyp91K2SwYQj1HMb01w
	 2jpZKIebJ+QXuCaMeATZjxnHs967NnfDU8OVGRFYWv6qcdkxUaY9b6A6OHkdHE7po56dX
	 2OnqNAZNJMxK8SoxYd660kynzJBESJybnbPsbN2XZd4qWq62xQYZKu2mvt8VrY89cog==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	arc=none smtp.remote-ip=45.14.194.44
Received: from webhooks-bot.alsa-project.org (vmi2259423.contaboserver.net
 [45.14.194.44])
	by alsa1.perex.cz (Postfix) with ESMTP id 6DED7F80027
	for <alsa-devel@alsa-project.org>; Mon, 14 Dec 2026 00:07:54 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz 6DED7F80027
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
From: GitHub pull_request - opened <github@alsa-project.org>
To: alsa-devel@alsa-project.org
Message-Id: <18f0f2db0f0fde00-webhooks-bot@alsa-project.org>
In-Reply-To: <alsa-project/alsa-ucm-conf/pr/955@alsa-project.org>
References: <alsa-project/alsa-ucm-conf/pr/955@alsa-project.org>
Subject: ucm2: CIX: add cix_sky1 HDMI/DP profile
Date: Mon, 14 Dec 2026 00:07:56 +0100 (CET)
Message-ID-Hash: 3GQBNIXQAX5OPSCDBBFFLUJNE67VE6PO
X-Message-ID-Hash: 3GQBNIXQAX5OPSCDBBFFLUJNE67VE6PO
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
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/3GQBNIXQAX5OPSCDBBFFLUJNE67VE6PO/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>

alsa-project/alsa-ucm-conf pull request #955 was opened from gonciarz:

The CIX Sky1 SoCs (CD8180/CD8160, also called CIX P1) have one sound card, cix_sky1, with several HDMI/DP playback PCMs, each with an "HDMI/DP,pcm=N Jack" control. Without a profile PipeWire offers a single "Stereo" output on PCM 0, which on the Radxa Orion O6N is a display output with no socket, so nothing is heard.

This profile makes one device per PCM whose jack control exists (PCMs 0-3), so it fits boards that wire up different outputs, and PipeWire follows the jack controls to the port with a monitor attached.

Tested on a Radxa Orion O6N (kernel 7.3.6): PCM 1 is the HDMI socket, PCM 2 the DisplayPort socket, PCM 0 has no socket; HDMI and DisplayPort both play, and alsaucm lists HDMI1-HDMI3 with their jack controls.

The profile was written by Igor Pecovnik for Armbian (https://github.com/armbian/build/pull/11165, GPL-2.0), and is contributed here under BSD-3-Clause with his permission: https://github.com/armbian/build/pull/11165#issuecomment-7680720576

Request URL   : https://github.com/alsa-project/alsa-ucm-conf/pull/955
Patch URL     : https://github.com/alsa-project/alsa-ucm-conf/pull/955.patch
Repository URL: https://github.com/alsa-project/alsa-ucm-conf
