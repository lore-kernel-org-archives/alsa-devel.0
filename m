Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 840E6606A31F
	for <alsa-devel@archiver.kernel.org>; Wed, 30 Dec 2026 16:39:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=d4F6tEcC;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=a3R4DkuH
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id 15515602B2;
	Wed, 30 Dec 2026 17:39:40 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz 15515602B2
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1798648785;
	bh=3MBxxgRVNKkdJ5BA2ZXV42KmBPn0mTWgPdZuBX5WUqg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Archive:List-Help:List-Owner:List-Post:List-Subscribe:
	 List-Unsubscribe:From;
	b=d4F6tEcCjA45ApXTDKqOZxsjGW8F+tOSBG8od64pAipAci11H/ZOxzXHWF4AvJ8aP
	 5BvskF/4udP+WH3LuTr0nJTtT5yaiJcVfcPke4L0wyNugdJz5Sp3zV8enyiaLSEYhi
	 FM/73te272xYsZPt7sc7A22T53C7doePYRB4i/0A=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id CFC39F8982D; Wed, 30 Dec 2026 17:32:54 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id AD837F8982D;
	Wed, 30 Dec 2026 17:32:54 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id A833FF80571; Wed, 30 Dec 2026 09:18:57 +0100 (CET)
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Spam-Level: 
X-Spam-Status: No, score=-13.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY autolearn=unavailable autolearn_force=no
	version=4.0.1
Authentication-Results: alsa1.perex.cz; arc=none smtp.remote-ip=117.135.210.4
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1798618737;
	b=HRDOLA7DoMPSPaTDC0sP9d/1kKBU3qzzRrVHR2Ovldqubb3j6sVaGvvGFFCtDQSPld87
	 8G1zfl8te6nvCF2nYU7Nup/GgJLjxN7/5yHVQKXJ8v/sPg1DdjSCnxvVn7quZVP15l2bz
	 0TP1C9/RfgK6mQzbenQHWb57zeomvMQQ0FDjSb1IMBRZQvSgfkmgr/HlOtARxaHZy6vad
	 y23ck1BC9I7Dku3PjT+GfaUR/8nqiksdgJxbzqaPMJA0GhljQRJMuBmRuVsYuIMqPG5UO
	 sF0KRR4EtM9Tg1OloukeMw+mJAYtyJwU/i/Sjo+V4D7mdjLyZZNM3iL0JjhZ6zhc/kA==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1798618737;
	h=DKIM-Signature:From:To:Subject:Date:Message-ID:MIME-Version;
	bh=3MBxxgRVNKkdJ5BA2ZXV42KmBPn0mTWgPdZuBX5WUqg=;
	b=DYRr6Xq1yQWlphmtt1QDi6AyXzmNbUocb8PEobWGU4FsQA/plxv+joIx+EuppNzxOkB4
	 8aWV1FKq0uuaDEs4fKT2wfAfSL6EVwLY3NNWh3s61MEvYH3mtI1KjVg6M02bzqMcGO7Ox
	 3hINAnSZQGZnMccYHE1XQT31N99DjBu5K/T4eBTIiK9Nd8CmnifRCBr8jwTZJHNGfbyus
	 RaVO3rza+Oa5sRhDw5D4ZaTWO22Oe6UYSrCEkGsJXkabLZUANWm6NbYYjMtv0loU/FGhG
	 qNe0C6ATrAL0BJHgjibT3mlqVAWg6AvkjWVEKZOyCfhZFOBiIakMGUWCy89amgoX6bg==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256
 header.s=s110527 header.b=a3R4DkuH;
	arc=none smtp.remote-ip=117.135.210.4
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest
 SHA256)
	(No client certificate requested)
	by alsa1.perex.cz (Postfix) with ESMTPS id 85497F80095
	for <alsa-devel@alsa-project.org>; Wed, 30 Dec 2026 09:18:54 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz 85497F80095
Authentication-Results: alsa1.perex.cz;
	dkim=pass (1024-bit key,
 unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256
 header.s=s110527 header.b=a3R4DkuH
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:Content-Type:
	MIME-Version; bh=I/UnXKgRAOw46iOZgxaf3/BoPpds+za38NvyYPVqJZ0=;
	b=a3R4DkuHMJFp8mjY3RqSQrnj2SAos9KtD9StdopJDsYlrQviEz4OjDl1NniXaj
	PU8AREkNO26/ZDkGRyWKM/sXZFEFSZnTUfcENGZ7dIuFlnIK3TopLRkQBn+h/1Pq
	LY70dnBiib34JWkJygzlqtaFfnpZjG/iFLGFEVRrE2YXI=
Received: from NUCI9.lan (unknown [])
	by gzsmtp1 (Coremail) with SMTP id PCgvCgA3O3dmvjRrquIFNQ--.63169S4;
	Wed, 30 Dec 2026 16:18:50 +0800 (CST)
From: River Zhou <riverzhou2000@163.com>
To: vkoul@kernel.org
Cc: yung-chuan.liao@linux.intel.com, pierre-louis.bossart@linux.dev,
 srini@kernel.org, david.rhodes@cirrus.com, rf@opensource.cirrus.com,
 lgirdwood@gmail.com, broonie@kernel.org, perex@perex.cz, tiwai@suse.com,
 i@seaslug.moe, j@metarealtyinc.ca, gregkh@linuxfoundation.org,
 arpith99@gmail.com, hverkuil+cisco@kernel.org, sakari.ailus@linux.intel.com,
 linux-arm-msm@vger.kernel.org, alsa-devel@alsa-project.org,
 linux-sound@vger.kernel.org, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org
Subject: [PATCH v3 2/2] ASoC: qcom: sm8250: cap Y700 playback to 48kHz for
 CS35L45 protection DSP
Date: Wed, 30 Dec 2026 16:18:50 +0800
Message-ID: <179861873018.9388.8861697667021939487@163.com>
In-Reply-To: <179861872626.9388.4041115127084787641@163.com>
References: <179861872626.9388.4041115127084787641@163.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CM-TRANSID: PCgvCgA3O3dmvjRrquIFNQ--.63169S4
X-Coremail-Antispam: 1Uf129KBjvdXoWrZFW8Zr1DZw43KrW8Ar4fZrb_yoWDAwbEka
	1Yga18uFWqvrZ8J3yDtFsIyrW5JrWIyw1qq3Z2gF47KryqyFZ5A348Xrs3urWfWrs3Zw15
	C3WDWay8ta47tjkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
	9fnUUvcSsGvfC2KfnxnUUI43ZEXa7IU0La93UUUUU==
X-CM-SenderInfo: pulyv2p2kr3jqqqqqiywtou0bp/xtbC7AuxtWs0vmsw3gAA3H
X-MailFrom: riverzhou2000@163.com
X-Mailman-Rule-Hits: nonmember-moderation
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; header-match-alsa-devel.alsa-project.org-0;
 header-match-alsa-devel.alsa-project.org-1; emergency; member-moderation
Message-ID-Hash: GEY5MUEZWXGXYTPNKIH62FLU2G2J7D72
X-Message-ID-Hash: GEY5MUEZWXGXYTPNKIH62FLU2G2J7D72
X-Mailman-Approved-At: Wed, 30 Dec 2026 16:32:03 +0000
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: "Alsa-devel mailing list for ALSA developers -
 http://www.alsa-project.org" <alsa-devel.alsa-project.org>
Archived-At: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/GEY5MUEZWXGXYTPNKIH62FLU2G2J7D72/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>

The CS35L45 protection DSP only supports sample rates up to 48 kHz on
this board. Cap the SM8250 playback stream to 48 kHz so userspace cannot
select 96 kHz and trip the protection path.

Signed-off-by: River Zhou <riverzhou2000@163.com>
---
 sound/soc/qcom/sm8250.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/sound/soc/qcom/sm8250.c b/sound/soc/qcom/sm8250.c
index 89e5259..9be9a5a 100644
--- a/sound/soc/qcom/sm8250.c
+++ b/sound/soc/qcom/sm8250.c
@@ -116,6 +116,10 @@ static int sm8250_be_hw_params_fixup(struct snd_soc_pcm_=
runtime *rtd,
=20
 static int sm8250_snd_startup(struct snd_pcm_substream *substream)
 {
+	if (substream->stream =3D=3D SNDRV_PCM_STREAM_PLAYBACK)
+		snd_pcm_hw_constraint_minmax(substream->runtime,
+					     SNDRV_PCM_HW_PARAM_RATE, 44100, 48000);
+
 	unsigned int fmt =3D SND_SOC_DAIFMT_BP_FP;
 	unsigned int codec_dai_fmt =3D SND_SOC_DAIFMT_BC_FC;
 	struct snd_soc_pcm_runtime *rtd =3D snd_soc_substream_to_rtd(substream);
--=20
2.56.0.windows.1

