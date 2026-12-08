Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 951EE606A31D
	for <alsa-devel@archiver.kernel.org>; Wed,  9 Dec 2026 16:56:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=HZfXa054;
	dkim=pass (1024-bit key, unprotected) header.d=senarytech.com header.i=@senarytech.com header.a=rsa-sha256 header.s=default header.b=Yik2fjY9
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id D98A560207;
	Wed,  9 Dec 2026 17:56:22 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz D98A560207
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1796835393;
	bh=VrEaDOE5v6+rQTStxUkTqAysvnx40MvWKGiJGE6A3u8=;
	h=From:To:Cc:Subject:Date:List-Id:List-Archive:List-Help:List-Owner:
	 List-Post:List-Subscribe:List-Unsubscribe:From;
	b=HZfXa054qyOizJLSZoJbHvh8ioPgCUFheF2m1xTA0/0Ng/KdN8/zgfH8XJq8jC0Uj
	 NWXxBo0Dv+lMtXS5wx53C17RP7uds8CrzkVcjoqFp7Yh3YJi9miZ6K5fTH4n2EKAwz
	 h7+kMD9VElWG0xIE4cA3HLkJF7yilSK5/cpZJCBg=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 42E04F80615; Wed,  9 Dec 2026 17:55:46 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id 13AC1F8061E;
	Wed,  9 Dec 2026 17:55:46 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 72433F80544; Tue,  8 Dec 2026 10:21:49 +0100 (CET)
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Spam-Level: 
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
Authentication-Results: alsa1.perex.cz; arc=none smtp.remote-ip=160.236.52.140
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1796721706;
	b=nTfdM1pBBYPG6edH4Zg9ci82Uq97ZfKosczsdKfJ2dYuTW6xT5O/kWx2g7+uKPtaDTgX
	 y0iBzeMAPP9o6JUaMoodYYOEACaq+clEgZBBwM4jLogAVE1bKI+yq2A8JwAPFSKcGT9nV
	 Hbj+AdptdwANAPywyyIZ/sYUUZAK1/PFOugDtkZru/7qvyQHeQ/aa1mZ8uSDEPocj1nkL
	 r6Q011HB8S0I4AqfTL83ZZJ2LhErTUFXhyEeuhY1Kw+DcS0ab6HhPmHfmVFWpX7U8pVfm
	 oq6ZetZIpS7hj0UO6bHN5zO8sMkxqfd4QBcmeH+XLDJONTWTZZ3Kvp1zD8I0Uh2XN6g==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1796721706;
	h=From:To:Subject:Date:Message-ID:MIME-Version:DKIM-Signature;
	bh=VrEaDOE5v6+rQTStxUkTqAysvnx40MvWKGiJGE6A3u8=;
	b=R39b5ZQ05n4h2aEQv0LCZfD4tdo2a37CMTYcjf7fKKhCyvEVT95RP4RXyn2ZbNLl7v59
	 7yPOVaNGXrn2bGlC3FsOXSqc8n95I2qieqEccaFV+r8XGoIft3jMxGs3F46e77eC/FDjP
	 5j4UEmpzwJHBeALuo1cFTmyDcHHTLjUEN6/duBxjxo0YFrS3d/fvzWXw9w909ukFDA5dH
	 hfg88CQWFy+AIPOjqIYSFdl4A+6hQXnm+adCR1D8iEgTl+Htq6uifwZPkOJgP34euMXBw
	 09e+35Y+1A4OFkq0K0Thjgoj1zHnrdBEibSobYfXR6fYFO3NR2TJlakQVDd+fCEuG5w==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	dkim=pass header.d=senarytech.com header.i=@senarytech.com
 header.a=rsa-sha256 header.s=default header.b=Yik2fjY9;
	arc=none smtp.remote-ip=160.236.52.140
Received: from mail-m16023652140.xmail.ntesmail.com
 (mail-m16023652140.xmail.ntesmail.com [160.236.52.140])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest
 SHA256)
	(No client certificate requested)
	by alsa1.perex.cz (Postfix) with ESMTPS id ECE14F8026D
	for <alsa-devel@alsa-project.org>; Tue,  8 Dec 2026 10:21:42 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz ECE14F8026D
Authentication-Results: alsa1.perex.cz;
	dkim=pass (1024-bit key,
 unprotected) header.d=senarytech.com header.i=@senarytech.com
 header.a=rsa-sha256 header.s=default header.b=Yik2fjY9
Received: from Wangqianghua.localdomain (unknown [163.125.217.35])
	by smtp.qiye.163.com (Hmail) with ESMTP id 7024a3eb1;
	Tue, 8 Dec 2026 17:21:34 +0800 (GMT+08:00)
From: Qianghua Wang <qianghua.wang@senarytech.com>
To: Mark Brown <broonie@kernel.org>
Cc: linux-sound@vger.kernel.org,
	alsa-devel@alsa-project.org,
	Liam Girdwood <lgirdwood@gmail.com>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	Cezary Rojewski <cezary.rojewski@intel.com>,
	Peter Ujfalusi <peter.ujfalusi@linux.intel.com>,
	Kai Vehmanen <kai.vehmanen@linux.intel.com>,
	Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>,
	bo liu <bo.liu@senarytech.com>,
	Qianghua Wang <qianghua.wang@senarytech.com>
Subject: [PATCH v4 0/1] ASoC: factor Senary SDCA helpers out of sn624x (step
 1)
Date: Tue,  8 Dec 2026 17:21:31 +0800
Message-ID: <20261208092132.764704-1-qianghua.wang@senarytech.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-HM-Tid: 0aa254f5553209d8kunmbdd3e4b84905ec
X-HM-MType: 1
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlCSB1IVhgYT0xITE5NTkMeT1YVFA
	kWGhdVEwETFhoSFyQUDg9ZV1kYEgtZQVlKTUhVSklOVUlKTFVITllXWRYaDxIVHRRZQVlPS0hVSk
	tISk9ITFVKS0tVSkJLS1kG
DKIM-Signature: a=rsa-sha256;
	b=Yik2fjY98JViRI7TzqVR7aDxZh3QBb5H9vn0ufYt3R5XNYfEjdjAK09YpUJ3G9Lm3PWXSd/58BgIjd7txDoqKq1uSwR41uTcMcGgvQk/UaBkPLa5GSlaJqL9B+7aocMP0fNlo4HsuetVbc03DrQDCamHgoQhl8YT1UIhdoFsQJ8=;
 s=default; c=relaxed/relaxed; d=senarytech.com; v=1;
	bh=hkSJbWahFS+wpW5ne5qMUJtJOp4yQktbaUUvGwfuRDg=;
	h=date:mime-version:subject:message-id:from;
X-MailFrom: qianghua.wang@senarytech.com
X-Mailman-Rule-Hits: nonmember-moderation
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; header-match-alsa-devel.alsa-project.org-0;
 header-match-alsa-devel.alsa-project.org-1; emergency; member-moderation
Message-ID-Hash: LR6ENVTD6MEPNJJHMDCOZ4UF5F2LXQ5N
X-Message-ID-Hash: LR6ENVTD6MEPNJJHMDCOZ4UF5F2LXQ5N
X-Mailman-Approved-At: Wed, 09 Dec 2026 16:55:33 +0000
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: "Alsa-devel mailing list for ALSA developers -
 http://www.alsa-project.org" <alsa-devel.alsa-project.org>
Archived-At: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/LR6ENVTD6MEPNJJHMDCOZ4UF5F2LXQ5N/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>

v4 respin per Mark Brown and Pierre-Louis Bossart: factor shared code out
of the in-tree SN624x driver first, then add SN622x in a follow-up series.

This posting is patch 1/1 only: senary-sdca-sdw-common.c plus an SN624x
refactor (intended no SN624x behavior change). No SN622x driver, sdw_utils,
or ACPI machine changes in this mail.

Base: current in-tree SN624x stack (dummy topology, SN6245, DMIC DisCo
handling, sdw_utils name_prefix, etc. — already on mainline for 7.5, not
in 7.4-rc). The diff is against the tip of that SN624x work (4e6ecc281).

Follow-up: SN622x on the shared helpers, then sdw_utils/ACPI, after this
refactor is reviewed.

Build-tested: x86_64, make M=sound/soc/codecs sn624x-sdca-sdw.o
senary-sdca-sdw-common.o (CONFIG_SND_SOC_SN624X_SDCA_SDW=m)

Signed-off-by: Qianghua Wang <qianghua.wang@senarytech.com>
---
 Qianghua Wang (1):
  ASoC: codecs: factor Senary SDCA helpers out of sn624x

 MAINTAINERS                               |   1 +
 sound/soc/codecs/Kconfig                  |   3 +-
 sound/soc/codecs/Makefile                 |   2 +-
 sound/soc/codecs/senary-sdca-sdw-common.c | 392 ++++++++++++++++++++++
 sound/soc/codecs/senary-sdca-sdw-common.h |  77 +++++
 sound/soc/codecs/sn624x-sdca-sdw.c        | 311 +++--------------
 6 files changed, 521 insertions(+), 265 deletions(-)
 create mode 100644 sound/soc/codecs/senary-sdca-sdw-common.c
 create mode 100644 sound/soc/codecs/senary-sdca-sdw-common.h
