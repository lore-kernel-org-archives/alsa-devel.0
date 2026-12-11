Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DCEF5606A31A
	for <alsa-devel@archiver.kernel.org>; Fri, 11 Dec 2026 14:01:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=kBW35YxP
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id 63186601FA;
	Fri, 11 Dec 2026 15:01:26 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz 63186601FA
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1796997696;
	bh=WyDnUUQyVVs9IMXljIPsfdoK9pNA3f6N8nzS3lIHZlM=;
	h=From:To:In-Reply-To:References:Subject:Date:List-Id:List-Archive:
	 List-Help:List-Owner:List-Post:List-Subscribe:List-Unsubscribe:
	 From;
	b=kBW35YxPLbTKBHqGG6+rhAZluW5hMV01g1/yOkhZtQsaBmEbPmBsD8WtLG/hmOe5c
	 pVpglua8w4vpFpTgiRdZkjkfbcfLSSKEiCjiGyDGyvDRQ+jiwkFNfn3OtPnGuihVBB
	 V0pX5d1N012iz/iqtyaiUVBTxbbWIZbfKkRgJjdE=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id F0828F806C4; Fri, 11 Dec 2026 15:01:02 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id A2EC3F806BF;
	Fri, 11 Dec 2026 15:01:02 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id EC698F80537; Fri, 11 Dec 2026 15:00:56 +0100 (CET)
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Spam-Level: 
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
Authentication-Results: alsa1.perex.cz; arc=none smtp.remote-ip=45.14.194.44
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1796997656;
	b=VKgAW+6t7KFZr0mGxV9tqKF16CvwTN/UpNhtbUDCMY62rqIuHojmvBbD2hxj0sXuANhi
	 8NHjU1C3IlFJCaKi4RUDlCkLRrGpE2iQLd7g0PtMt5zhEHtEugzklEawnl3efIotpC7WV
	 /trJH7Uv2twvCT68+mafZsUGdcX3wiqjv1s9FuebKwWcBg+I0LvR4v3GagXulVVvf2dK2
	 O3gVkL30UynZDudRsSTNGf3RNXRuF7SdSQiJgigrVqmqEWYppPrjiVjX6gIe7Of5lyMTI
	 7zgaWOiGr5I6Vm+RM2puZmS53NjyuGWiXnEeiNIQkV01H3ekSjHMVG6HZb85pjmoemw==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1796997656;
	h=MIME-Version:From:To:Message-Id:Subject;
	bh=WyDnUUQyVVs9IMXljIPsfdoK9pNA3f6N8nzS3lIHZlM=;
	b=Oev7FqeUVnhecc4SSHXjDhZXP5vVEZjZET32zlGcicIKtd+lnxoFMBD4w0obb40PW5U+
	 3ynZ9Zpsax+xZMx4y+AvSfojkV6lFjWgNR8+oT9KlvGkwH+FSYfIZej4h5lBycEaQO+pk
	 bj5ikMSWUtAQD6aUlMLsuvMQzZORCUjE/IR5AtEAUG8KY9tKc9MWm1Qext7Rpf8C8nLae
	 7gYtBXSFPTG8Q5lm1pdJiLHAXmvOABW9xNMtdfXpuCXaYs/pn0JLdYMX8L9+rdwIAWmHk
	 IWOnJLwC7E4xcvJdEX3HZSNB7nv6R5dzZRVs3wSe2hvI8Ffu8fM5iNnHkhXYOntF3Yw==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	arc=none smtp.remote-ip=45.14.194.44
Received: from webhooks-bot.alsa-project.org (vmi2259423.contaboserver.net
 [45.14.194.44])
	by alsa1.perex.cz (Postfix) with ESMTP id 600D8F8001D
	for <alsa-devel@alsa-project.org>; Fri, 11 Dec 2026 15:00:53 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz 600D8F8001D
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
From: GitHub pull_request - opened <github@alsa-project.org>
To: alsa-devel@alsa-project.org
Message-Id: <18f037d830ea9a00-webhooks-bot@alsa-project.org>
In-Reply-To: <alsa-project/alsa-ucm-conf/pr/949@alsa-project.org>
References: <alsa-project/alsa-ucm-conf/pr/949@alsa-project.org>
Subject: sof-soundwire: cs42l45: Add support for Line In/Out
Date: Fri, 11 Dec 2026 15:00:56 +0100 (CET)
Message-ID-Hash: WZAQFGLZHEPIRF452M63CWW3LFCSRZXH
X-Message-ID-Hash: WZAQFGLZHEPIRF452M63CWW3LFCSRZXH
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
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/WZAQFGLZHEPIRF452M63CWW3LFCSRZXH/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>

alsa-project/alsa-ucm-conf pull request #949 was opened from charleskeepax:

Add support into the UCM for handling line connections.

Request URL   : https://github.com/alsa-project/alsa-ucm-conf/pull/949
Patch URL     : https://github.com/alsa-project/alsa-ucm-conf/pull/949.patch
Repository URL: https://github.com/alsa-project/alsa-ucm-conf
