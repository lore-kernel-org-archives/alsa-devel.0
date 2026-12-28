Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C269606A31F
	for <alsa-devel@archiver.kernel.org>; Wed, 30 Dec 2026 16:32:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=g6hN4XMt;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=E2uE66S7
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id 8A2AC601EF;
	Wed, 30 Dec 2026 17:32:48 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz 8A2AC601EF
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1798648373;
	bh=1cPIDphOlubW6cves26a3WBWAHT8Pms0NgWBOPKzFkk=;
	h=From:To:Cc:Subject:Date:List-Id:List-Archive:List-Help:List-Owner:
	 List-Post:List-Subscribe:List-Unsubscribe:From;
	b=g6hN4XMtCMkRizMQuvGBfvSJ+tpSnwZVrQAKaT7n32q91E0thLnuQN4+wOqiQojhx
	 bTBrKotcbOKIfQEk78VUrX8MO55On6OT66BDR2jMEcd+mViDiPkA5WM/AHaHmyJaf9
	 90EidApjj5qG/8PLqYdgaD7oOVTDg6rdDMbEj4Kk=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id AED6CF80690; Wed, 30 Dec 2026 17:31:43 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id B639EF80693;
	Wed, 30 Dec 2026 17:31:43 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 34548F80544; Mon, 28 Dec 2026 07:29:51 +0100 (CET)
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Spam-Level: 
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=no
	autolearn_force=no version=4.0.1
Authentication-Results: alsa1.perex.cz; arc=none smtp.remote-ip=220.197.31.2
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1798439389;
	b=lHCeoFOD0RlFXN6lwzy2cISQDjGTz10Zl5Lw6XaaelVoSeVYVui06USpTZikNWgV2Jw0
	 r779tMRVk3wOpA71t7m2xj3+0QAISSvYhEgeOX6GNKFn5dYdQ/l1jKOagaD5j065y/YYU
	 3A8WlTDP7ol7ZabL9s61eB2MJ75kk2zU+0c1vngD0Hj8sMirXfLqlVgPt8ubJ5RJlk9aP
	 FWvRFQPHDw5/sq7yCN41fnb13TWsR5fd5CVEkwN2qmUJ+fRvLuZV+N0qtxh/DIh4uDL8F
	 mJDip9T9MNq7J9DtzEK83HALSdK/eFcxkl4Ibl2khJNeI5rWFGMAlD9gpBFWkSE2lJQ==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1798439389;
	h=DKIM-Signature:From:To:Subject:Date:Message-ID:MIME-Version;
	bh=1cPIDphOlubW6cves26a3WBWAHT8Pms0NgWBOPKzFkk=;
	b=faqxO4SIrk0Aw7+nNu6wAH5zQe7Q+J9ddz39l8/KXq/Bn3IVgpZfkqwEtxD/52LyjXk+
	 nU7bs5gmxJkMVSth0CDs5e1oMIGeahc70Fnr6dcfvm6UTM8aKvX20B5Dn7tOJRzYP0S8/
	 O/bm9d2rWvo5WO0ij4/4EpbGgXG+ChOx9RCc0SDFFqEOovt6ZK5fMIqYgfk0DTeuwRm4E
	 AwX4jOXO1Rpjj2G7j5KXfp1XYFVs9WkAeVNzxVBqAbHTkFM8D0XZ+J+3JXt1d899oWDEG
	 d51gfqYgu/8RHTcE1x8ZFJW7DvxWjTy6y34o1fyjnXxKDxQvEiYdGo6Br4kAVaNWnCA==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256
 header.s=s110527 header.b=E2uE66S7;
	arc=none smtp.remote-ip=220.197.31.2
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest
 SHA256)
	(No client certificate requested)
	by alsa1.perex.cz (Postfix) with ESMTPS id 2B76EF8051F
	for <alsa-devel@alsa-project.org>; Mon, 28 Dec 2026 07:29:47 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz 2B76EF8051F
Authentication-Results: alsa1.perex.cz;
	dkim=pass (1024-bit key,
 unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256
 header.s=s110527 header.b=E2uE66S7
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version:
	Content-Type; bh=nMh69raCSCj/ckOCpDkRah+lVWZr/VLgadTpYY3qB10=;
	b=E2uE66S7jpQCPhSfoocG+X1FgYG+qQBIkn6TtNsay2QiW/qQrA19rSHQsRh6MG
	yD5RibM2Amh44IVvcL2y08i7fSP1PQENEf95rmdxLp5huCXXkRVNEpJZzWKtLfl2
	am1yrKKJl5/qQFRVwXP3avL18I+CeOvxS84LsBdlxHhXQ=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g1-4 (Coremail) with SMTP id
 _____wBXH8_VATJrH7pZRg--.56320S2;
	Mon, 28 Dec 2026 14:29:42 +0800 (CST)
From: River Zhou <riverzhou2000@163.com>
To: vkoul@kernel.org
Cc: yung-chuan.liao@linux.intel.com,
	pierre-louis.bossart@linux.dev,
	srini@kernel.org,
	david.rhodes@cirrus.com,
	rf@opensource.cirrus.com,
	lgirdwood@gmail.com,
	broonie@kernel.org,
	perex@perex.cz,
	tiwai@suse.com,
	i@seaslug.moe,
	j@metarealtyinc.ca,
	gregkh@linuxfoundation.org,
	arpith99@gmail.com,
	hverkuil+cisco@kernel.org,
	sakari.ailus@linux.intel.com,
	linux-arm-msm@vger.kernel.org,
	alsa-devel@alsa-project.org,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 0/17] ASoC: qcom and codec fixes for SM8250/Y700
Date: Mon, 28 Dec 2026 14:29:38 +0800
Message-ID: <03-audio-cover-20261228@163.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-CM-TRANSID: _____wBXH8_VATJrH7pZRg--.56320S2
X-Coremail-Antispam: 1Uf129KBjDUn29KB7ZKAUJUUUUU529EdanIXcx71UUUUU7v73
	VFW2AGmfu7bjvjm3AaLaJ3UbIYCTnIWIevJa73UjIFyTuYvjxU3j2NDUUUU
X-CM-SenderInfo: pulyv2p2kr3jqqqqqiywtou0bp/xtbC7Bbc4GsyAdYgcgAA3a
X-MailFrom: riverzhou2000@163.com
X-Mailman-Rule-Hits: nonmember-moderation
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; header-match-alsa-devel.alsa-project.org-0;
 header-match-alsa-devel.alsa-project.org-1; emergency; member-moderation
Message-ID-Hash: E5ZZ4PKB6JBJC6QP4YJPSDWSZYN4ADQC
X-Message-ID-Hash: E5ZZ4PKB6JBJC6QP4YJPSDWSZYN4ADQC
X-Mailman-Approved-At: Wed, 30 Dec 2026 16:31:33 +0000
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: "Alsa-devel mailing list for ALSA developers -
 http://www.alsa-project.org" <alsa-devel.alsa-project.org>
Archived-At: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/E5ZZ4PKB6JBJC6QP4YJPSDWSZYN4ADQC/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>

This series contains ASoC: qcom and codec fixes for SM8250/Y700 for the Lenovo Legion Y700 Gen1
(TB-9707F, SM8250-AC).  It is a focused subset of the Y700 out-of-tree
work rebased onto Linux 7.3.11; each patch is intended to be reviewed
independently by the subsystem maintainers.

The series was tested on a Lenovo TB-9707F running Linux 7.3.11-y700
with the corresponding board support.  Generic fixes were also
validated in the full Y700 tree.  Some patches are RFC because the
board-specific driver/DTS still needs mainline review.

Please review the individual patches for details and test evidence.
---

