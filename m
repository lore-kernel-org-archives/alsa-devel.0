Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33294606A31A
	for <alsa-devel@archiver.kernel.org>; Sun, 27 Dec 2026 14:07:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=eO9WHcpT
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id 40275601F7;
	Sun, 27 Dec 2026 15:07:31 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz 40275601F7
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1798380461;
	bh=qLnNUmiTW1fe+kzIhErrk60cs4+IGFFWoOITB+1nTc4=;
	h=From:To:In-Reply-To:References:Subject:Date:List-Id:List-Archive:
	 List-Help:List-Owner:List-Post:List-Subscribe:List-Unsubscribe:
	 From;
	b=eO9WHcpT6JBhHv4OCn43RRPH5XVR2a8DDk7yWhQuUSDUjy9FmqbQiYOnL1x4SCPVr
	 4yJowi9su5UekKwa31vRULyksHcyRNhoXQQW++Aw1o/SMys9xOM1JJnCqfOmX76mX7
	 +C4VdaIO1eMwpGhz3yk1Fjj1OT+7wVLHPvKev0kQ=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 04C10F805FA; Sun, 27 Dec 2026 15:07:06 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id A8EEFF80603;
	Sun, 27 Dec 2026 15:07:06 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id AF367F802DB; Sun, 27 Dec 2026 15:07:00 +0100 (CET)
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Spam-Level: 
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
Authentication-Results: alsa1.perex.cz; arc=none smtp.remote-ip=45.14.194.44
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1798380419;
	b=dxGfFKP/quE2RR6kKAbCynYPQL4+5/oM5T9lIAMJnWCgYqlFjSi/zczM2567ewiKJC3C
	 JCeVSLhkMXiFqxAY6iahxksH+tUCVChhsu02UPveA08LNFWMZdSs9e19ys/pVP9VQqLco
	 VcgQ41PecLd0BdK+IAchOMJLwgBGvw1nkMIX+Ct/TMSjuiVTsDZ5lV1JdZK/Rcs9zWZiC
	 rcuEYKR/60B3udHO+yZAPlHKa0uoRGtHyTqzYxqV4gvVYrTsdmf9wPV5hRINYBTG3vJFi
	 vxv02rew0O6krtX0rNP2hTRTiQib/6M5U3nWV3Jmvij5SOwya8prJkHwgD/bitAqb8g==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1798380419;
	h=MIME-Version:From:To:Message-Id:Subject;
	bh=qLnNUmiTW1fe+kzIhErrk60cs4+IGFFWoOITB+1nTc4=;
	b=nLItYHvhvQdnigh6oVGxKeCwRuqMb8lPy2VU+tgrCy/D49OJw+mw0jI4eJVMd8q6FnYI
	 Jn0/vs0ZcAofRbRNNdocN5QGDQOecCwcnzxABTaSx9XL5Ec8qxjB2bMvMBkJHP0KKAz+G
	 KFic0zaPEd/X0FSjfSsN36eRPS4vAS4GQDBWW96nX9/aHyZCgWeAgiDXDRIbgXQrq6I67
	 Zm5IE96iqA9x7Uut29AezVRf0SbUyw2Ya+HiiTVcZWUlU5/abWGeyzIPFEaDYcu/KJZ+W
	 EvhmnX/GhAK/KDVxE14wLwTYpHi9OKZ+Xc2j8VC132FUY5w/iAi/r740OjDFpY0rXBA==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	arc=none smtp.remote-ip=45.14.194.44
Received: from webhooks-bot.alsa-project.org (vmi2259423.contaboserver.net
 [45.14.194.44])
	by alsa1.perex.cz (Postfix) with ESMTP id D74BBF80020
	for <alsa-devel@alsa-project.org>; Sun, 27 Dec 2026 15:06:57 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz D74BBF80020
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
From: GitHub pull_request - opened <github@alsa-project.org>
To: alsa-devel@alsa-project.org
Message-Id: <18f5217621b82000-webhooks-bot@alsa-project.org>
In-Reply-To: <alsa-project/alsa-ucm-conf/pr/978@alsa-project.org>
References: <alsa-project/alsa-ucm-conf/pr/978@alsa-project.org>
Subject: ucm2: Qualcomm: x1e80100: Add Lenovo IdeaPad Slim 3 15Q8X10
Date: Sun, 27 Dec 2026 15:07:00 +0100 (CET)
Message-ID-Hash: O7AADEY37FXC4WIASUL2WLBTU2Z3KMXV
X-Message-ID-Hash: O7AADEY37FXC4WIASUL2WLBTU2Z3KMXV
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
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/O7AADEY37FXC4WIASUL2WLBTU2Z3KMXV/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>

alsa-project/alsa-ucm-conf pull request #978 was opened from jglathe:

Add UCM for the Lenovo IdeaPad Slim 3 15Q8X10 (X1P42100/X1-26-100):
- 2x WSA884x speakers (MultiMedia2, hw:X,1)
- WCD938x headphones (MultiMedia1, hw:X,0) and headset mic (MultiMedia3, hw:X,2)
- 2x internal DMICs (MultiMedia4, hw:X,3)
- DP0 / USB-C alt mode (MultiMedia5, hw:X,4) and DP2 / HDMI via PS185HDM (MultiMedia7, hw:X,6) on dedicated streams

Requires topology X1E80100-LENOVO-Ideapad-3-tplg.bin.

The IdeaPad Slim 5 regex also matched this machine (case-insensitive match on the '5' in 15Q8X10), narrow it.

Based on the work of Matheus Polkorny (alsa-ucm-conf PR #879).

Request URL   : https://github.com/alsa-project/alsa-ucm-conf/pull/978
Patch URL     : https://github.com/alsa-project/alsa-ucm-conf/pull/978.patch
Repository URL: https://github.com/alsa-project/alsa-ucm-conf
