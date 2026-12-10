Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB372606A31A
	for <alsa-devel@archiver.kernel.org>; Thu, 10 Dec 2026 04:20:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=Tc8PDsWw
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id 73B8260222;
	Thu, 10 Dec 2026 05:20:08 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz 73B8260222
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1796876418;
	bh=wZcoQX3GQDy632LNhTnonRkO6HXZO3MzGX+2OAzEUbM=;
	h=From:To:In-Reply-To:References:Subject:Date:List-Id:List-Archive:
	 List-Help:List-Owner:List-Post:List-Subscribe:List-Unsubscribe:
	 From;
	b=Tc8PDsWwBkzs+DFeOh9hDNIiwUFEHdIFDuqJdi6oNLJBpjaCReSQp7KDr33hVJ37O
	 gtB6BasgdrwalxvF+QGLaiNhSNiaBaJ3H6LOI6LhBGKbVpwcPYUfEeDlWO1tosqwAR
	 sRo4FGcvNwi2nQD5EjZNdXqbjMqTPsgW8cxildos=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 2F3BBF806C4; Thu, 10 Dec 2026 05:19:44 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id 7ED31F806C5;
	Thu, 10 Dec 2026 05:19:44 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 07076F804D6; Thu, 10 Dec 2026 05:19:39 +0100 (CET)
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Spam-Level: 
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
Authentication-Results: alsa1.perex.cz; arc=none smtp.remote-ip=45.14.194.44
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1796876378;
	b=MLO+vkIk+mfepRMUV7MzWd7H2+lMxrmz/KiEn5+x8x9Onx00dD8l137CMqufxcFH3VsM
	 1cGRefZw3m3Pxzvwdf0Lxaxg6bd0wgeP0DiXG39kSkylhhtZH4TbBQKZfsA0C1J0yGGP6
	 sGM0HcFIdstTmic8f+Sg8vjLPfLEnRbbOSoyqn1/5egFMgBB4G+TuTGVpin3PeFPw4xt5
	 q39xvSFt5J5SDjzeAQODCMRDv9tIqSEQq80OeYVGh+fXS/dgEkULmOoNSp3upH7r3gMQi
	 0siO1BXjY736vVnhg6FbtpMaY2VzrJ0V0CCaUmNmtfKUZ3zk/xsXKRjQpGUXw18h5hg==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1796876378;
	h=MIME-Version:From:To:Message-Id:Subject;
	bh=wZcoQX3GQDy632LNhTnonRkO6HXZO3MzGX+2OAzEUbM=;
	b=QPQ8EsCpVSj3wD7OgBEwAYMEmc+LWxBXzUX1+9i/3FtNLpZKbxwALQsFPeRw979gt4jR
	 tW5mmP/MnmGgpdRu76aD+2o+gPU/MlZp6pXiW/nXbFPdXBmxBg9sEadR9ZnmcpIT8v8xZ
	 bJ5/lqusaT8K3jC7fZrwJq3YjFrDTDthA83ZFIKO3/thwzu8Kp0QDp94DMUW8BRHqXssH
	 7HyElXGuX1MLxANbQgt4MaramYmVR0/uULm2V/VWaJqTlRQA3EyOsQ9cRizS89UiesTwz
	 g0h9Ibet+iSpA4yn68ZVKOFzdffk995IKhlCCark109L6HdEUJCwf8ZhtIyzQAKy8Rw==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	arc=none smtp.remote-ip=45.14.194.44
Received: from webhooks-bot.alsa-project.org (vmi2259423.contaboserver.net
 [45.14.194.44])
	by alsa1.perex.cz (Postfix) with ESMTP id 6802DF8021D
	for <alsa-devel@alsa-project.org>; Thu, 10 Dec 2026 05:19:36 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz 6802DF8021D
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
From: GitHub pull_request - opened <github@alsa-project.org>
To: alsa-devel@alsa-project.org
Message-Id: <18efc98b69895800-webhooks-bot@alsa-project.org>
In-Reply-To: <alsa-project/alsa-lib/pr/547@alsa-project.org>
References: <alsa-project/alsa-lib/pr/547@alsa-project.org>
Subject: conf: USB-Audio: Add Poly Voyager Focus 2 (USB cable) to the IEC958
 blacklist
Date: Thu, 10 Dec 2026 05:19:39 +0100 (CET)
Message-ID-Hash: JMWQNAM4OQLJXCIMT7SJYZRQFYYUX5FG
X-Message-ID-Hash: JMWQNAM4OQLJXCIMT7SJYZRQFYYUX5FG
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
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/JMWQNAM4OQLJXCIMT7SJYZRQFYYUX5FG/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>

alsa-project/alsa-lib pull request #547 was opened from tonymitchell:

The Poly Voyager Focus 2 connected by USB cable (047f:0154) is a headset with no S/PDIF | IEC958 connector; its only output terminal is of type Headset (0x0402). Add it to the blacklist to prevent it being opened, so PulseAudio and PipeWire stop offering a "Digital Stereo (IEC958)" profile for it.

Tested with PipeWire: with this entry the "Digital Stereo (IEC958)" profile is no longer offered.

Signed-off-by: Tony Mitchell <tony.mitchell@live.ca>

Request URL   : https://github.com/alsa-project/alsa-lib/pull/547
Patch URL     : https://github.com/alsa-project/alsa-lib/pull/547.patch
Repository URL: https://github.com/alsa-project/alsa-lib
