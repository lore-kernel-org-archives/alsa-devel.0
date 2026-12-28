Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1945606A31F
	for <alsa-devel@archiver.kernel.org>; Wed, 30 Dec 2026 16:34:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=Fx3ai0TO;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=FJM9wxsR
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id 3D0BF60257;
	Wed, 30 Dec 2026 17:34:44 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz 3D0BF60257
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1798648489;
	bh=eJBXtzghSqI1aXC/a0ed08KdOqUPcnvkp9cZvmalZLY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Archive:List-Help:List-Owner:List-Post:List-Subscribe:
	 List-Unsubscribe:From;
	b=Fx3ai0TOPornE/3ACMG1RS7LERLFxP9i80A1ePOk9rNb9XM/D6tbKbMdxJyt7Nrp0
	 gfJnKSMgknVHIxVOlp5Gv4z/ua3vFHFGugVzjcPtyZk+Mhau6/5YmvCvKW8YhUZaor
	 DGn2ONeDxX2oZR4SpXP3btygim+bk4tvImw3gu5g=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 23A7DF80852; Wed, 30 Dec 2026 17:32:04 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id 98D72F80854;
	Wed, 30 Dec 2026 17:32:04 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 3930DF805CA; Mon, 28 Dec 2026 07:30:05 +0100 (CET)
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Spam-Level: 
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=unavailable
	autolearn_force=no version=4.0.1
Authentication-Results: alsa1.perex.cz; arc=none smtp.remote-ip=220.197.31.3
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1798439402;
	b=DX1difyBqnUQVKdPy+Kv9LHYBZ05OHioY8M8PIDQ/duxRlyOT3rWnCRszCViLXd+PNs2
	 2UrZ9lFVRm+EhHp32fPS3PeNdSI1v4jpZ4UZSXO1t5lgp9FsCcQ4b+LU49eT30NEhOGla
	 lDIJ1QlkuodLyVHeDcRVDCn3/ceEOeOd8/l+BTSXbeO3ciIgo+VRAwvJC3Zwg7avoTdEp
	 0f32VEHZiUmb2vaXAYl5xMYVTio8NJvX9uMqP82k3uMBDbzNiN9Cji0TLFPrLlGWP7EX2
	 U7cTH22AD7HelxcMvpsdZ4cqyqemlm+x8Yg1xWWaERT0wEij6J1PEK4rMno5groRX3g==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1798439402;
	h=DKIM-Signature:From:To:Subject:Date:Message-ID:MIME-Version;
	bh=eJBXtzghSqI1aXC/a0ed08KdOqUPcnvkp9cZvmalZLY=;
	b=jOovxv9ljSI3t7q1iUffHrCbdXuMxwNtkwNzlBfdD1eP7e/VIZtjNIRLb6XJ0ggg4HoS
	 ZjnERmvUXRhj5TOQ7LbJ9Usg1NUfg8qbHx5r4BpKUL5MRaMHIKRux1/A7OOAOiubwBM9d
	 2ttlxgn7rHvWRR4D9By5raztEqqNEWxg/8z36+OHAElWNfkVhPOaD0BkDtbAvYvzRCavs
	 Dn8cIiS34vPKiJ53kHcubsYkb7uHpjU9IzOWMvcDDTtx5EPFBcScwl2XSfuOAS7nfzCs2
	 YXbxT0OmvVElumqNyu5gcssTJUcuRjhiTK3LTWJ/dBvd4Te1JaynT4emkMCmavJxCxg==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256
 header.s=s110527 header.b=FJM9wxsR;
	arc=none smtp.remote-ip=220.197.31.3
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest
 SHA256)
	(No client certificate requested)
	by alsa1.perex.cz (Postfix) with ESMTPS id B3EADF8003C
	for <alsa-devel@alsa-project.org>; Mon, 28 Dec 2026 07:30:00 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz B3EADF8003C
Authentication-Results: alsa1.perex.cz;
	dkim=pass (1024-bit key,
 unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256
 header.s=s110527 header.b=FJM9wxsR
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=Bb
	XJEcc3GsknVC9xsp1oJCCe6Yiu+RCafubUQpwjE3c=; b=FJM9wxsRwoUhuPGTS2
	mcGkZSspfcAqCAJ52O7zGHmaMvo2tX9tl6mOv+EP9i4TZ31R1+OUTtPK9yK9HyPE
	BkFf/Hv7BxjYmKtyC29foF6qQk6mgSb13drHNrE0VgLKDtWGELpUmbI+DYIu6wjG
	qSV9R+pBX9smnZQREq+hPtB28=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g1-3 (Coremail) with SMTP id
 _____wD3f17jATJre_86Rg--.17986S2;
	Mon, 28 Dec 2026 14:29:56 +0800 (CST)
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
Subject: [PATCH 7/17] ASoC: codecs: wcd938x: fix wrong RDAC HD2 register in
 HPHL DAC POST_PMD
Date: Mon, 28 Dec 2026 14:29:53 +0800
Message-ID: <20261228062953.1856-1-riverzhou2000@163.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <03-audio-cover-20261228@163.com>
References: <03-audio-cover-20261228@163.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID: _____wD3f17jATJre_86Rg--.17986S2
X-Coremail-Antispam: 1Uf129KBjvJXoWrtw17tw1DAFWUWw1DKr17KFg_yoW8Jr47p3
	93CrWkJ345Kr1Fy3WSv3Z5Aas7G348uFs3C3Wjy3y5Ars8WrZrWFn3ta4ayFWkXryagrnI
	9FZxCrZ7Jr15K3DanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07j-jjgUUUUU=
X-CM-SenderInfo: pulyv2p2kr3jqqqqqiywtou0bp/xtbC7ATg5GsyAeQinAAA3u
X-MailFrom: riverzhou2000@163.com
X-Mailman-Rule-Hits: nonmember-moderation
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; header-match-alsa-devel.alsa-project.org-0;
 header-match-alsa-devel.alsa-project.org-1; emergency; member-moderation
Message-ID-Hash: MOCNADTYXDV5VLDQL6BL4YVLLUBG3NOK
X-Message-ID-Hash: MOCNADTYXDV5VLDQL6BL4YVLLUBG3NOK
X-Mailman-Approved-At: Wed, 30 Dec 2026 16:31:35 +0000
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: "Alsa-devel mailing list for ALSA developers -
 http://www.alsa-project.org" <alsa-devel.alsa-project.org>
Archived-At: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/MOCNADTYXDV5VLDQL6BL4YVLLUBG3NOK/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>

From: Jiekai He <i@seaslug.moe>

wcd938x_codec_hphl_dac_event() programs
WCD938X_HPH_NEW_INT_RDAC_HD2_CTL_L (0x3133) on POST_PMU, but erroneously
writes WCD938X_HPH_NEW_INT_RDAC_HD2_CTL_R (0x3136) on POST_PMD. This
leaves the left channel HD2 resistor divider stuck at 0x82 after
teardown and corrupts the right channel divider if HPHL powers down
while HPHR is active.

Write WCD938X_HPH_NEW_INT_RDAC_HD2_CTL_L in HPHL POST_PMD to match
POST_PMU and wcd937x/wcd939x.

Fixes: 8da9db0cd669 ("ASoC: codecs: wcd938x: add playback dapm widgets")
Signed-off-by: Jiekai He <i@seaslug.moe>
---
 sound/soc/codecs/wcd938x.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/sound/soc/codecs/wcd938x.c b/sound/soc/codecs/wcd938x.c
index 9a9ea37ec..6b553eee2 100644
--- a/sound/soc/codecs/wcd938x.c
+++ b/sound/soc/codecs/wcd938x.c
@@ -506,7 +506,7 @@ static int wcd938x_codec_hphl_dac_event(struct snd_soc_dapm_widget *w,
 		break;
 	case SND_SOC_DAPM_POST_PMD:
 		snd_soc_component_write_field(component,
-			WCD938X_HPH_NEW_INT_RDAC_HD2_CTL_R,
+			WCD938X_HPH_NEW_INT_RDAC_HD2_CTL_L,
 			WCD938X_HPH_RES_DIV_MASK, 0x1);
 		break;
 	}
-- 
2.43.0

