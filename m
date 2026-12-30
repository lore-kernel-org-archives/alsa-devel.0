Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 520F6606A31F
	for <alsa-devel@archiver.kernel.org>; Wed, 30 Dec 2026 16:39:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=fdxjUfZk;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=inJv/xFN
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id BBAD5602B8;
	Wed, 30 Dec 2026 17:39:04 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz BBAD5602B8
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1798648749;
	bh=4dskWK6Cw9sng3deVJWz3HISjwWrnUnvWLZ6UIh6XUg=;
	h=From:To:Cc:Subject:Date:List-Id:List-Archive:List-Help:List-Owner:
	 List-Post:List-Subscribe:List-Unsubscribe:From;
	b=fdxjUfZkKlKiUDpDIMiuMGhaFZuozRPEwzLqmipU8MLgx7PFV6FQ8eIVwcQcNy/D4
	 e4EjBfzNTtKEYNCvoBqkgR4g22dPfir08ttJLTO2H0qHAkEqHLY8ZGGBvkBFfNXOHJ
	 eei0MDgQZJlM3r0ItSycoZLaDe0KniScCbafEtYE=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 08B7BF897DA; Wed, 30 Dec 2026 17:32:50 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id E1C92F897DA;
	Wed, 30 Dec 2026 17:32:49 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id A02D7F80588; Wed, 30 Dec 2026 09:18:54 +0100 (CET)
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Spam-Level: 
X-Spam-Status: No, score=-3.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY autolearn=no
	autolearn_force=no version=4.0.1
Authentication-Results: alsa1.perex.cz; arc=none smtp.remote-ip=220.197.31.3
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1798618734;
	b=eS/aEQL3osuytUoUoqIg1E7nZ8II8P7KKpue4fKZDX1CPmAN6sUfFEJziq1BzrJAFspz
	 qOMRbPmv+nlphiuujOu0inCKhOsAcZ0bGHDNOIBU0HrtCPO0TQpJqxd3txjHenuEf2Q0m
	 fTMCN/lsnrKC0iGsSdfPdH4fqxYekDq4YR+XoBEIY2yetArVQhssQfdcWeni5dnzX25pa
	 LNJJFY6kf25tMhV3u6JjBrD8N7v8Aag/U1bGhV/LP/fnWrgvtWIdMMotRJDDnBQ8UYxa+
	 SUMLSFIhN5mN2z4VjCJc9LVJxayWuGtvykhSmeFTYeHUDzVS3CeVc6sj2cY16dpQ4OA==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1798618734;
	h=DKIM-Signature:From:To:Subject:Date:Message-ID:MIME-Version;
	bh=4dskWK6Cw9sng3deVJWz3HISjwWrnUnvWLZ6UIh6XUg=;
	b=gdI5Db0mxFbGocOZTy46no4pQVOJxd0Pz6MWW0HmjDwUXi+PveTefUy97oHJJ0yNfVYI
	 M3h8PxMXJ4V9fnhTXgtN9LZzZVOV7UqAj+C4KiiO/4+S5QsTJlV9SZWvv4PIuHOxlcQSV
	 +iVFqRqh8Ax9idX4CUvWEcbzjmtBlLc79Db8nxl3RoS6NHtR1uKLHX3Ir4T03XJZUXhhr
	 ITlXtjkZXi9m4D/0s5qetYqNNMO7pLdhgapFFD8biGYWl9CP3XaKdcIz11rFceikQDMfe
	 DnXx+FDk8Scau8xVZrvNJLnfS9UmplTjyJXCh53OPA/JDZUebJvw7b6x73BeYKjBHtg==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256
 header.s=s110527 header.b="inJv/xFN";
	arc=none smtp.remote-ip=220.197.31.3
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest
 SHA256)
	(No client certificate requested)
	by alsa1.perex.cz (Postfix) with ESMTPS id 0FAD4F80510
	for <alsa-devel@alsa-project.org>; Wed, 30 Dec 2026 09:18:51 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz 0FAD4F80510
Authentication-Results: alsa1.perex.cz;
	dkim=pass (1024-bit key,
 unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256
 header.s=s110527 header.b=inJv/xFN
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:Content-Type:
	MIME-Version; bh=eJHkAD8Jv/maztAosIpWAezz2l9Ntsd30ImEeNeeigc=;
	b=inJv/xFNXltTR+S5ulTT0NpjXu9+rD/wzbyw6baK4ncLer9zn+cEGpdO5sapT+
	y64OJUlwgc/+UWxXdoT4TPWV0L+XzbxSf/7s5EuKw/82gjFTe85YPjdNNkRHXST5
	FU6wj6Kq2rCyw6JI7lgBwLlZc4z4zEf8gwf221SwBRvrM=
Received: from NUCI9.lan (unknown [])
	by gzsmtp1 (Coremail) with SMTP id PCgvCgA3O3dmvjRrquIFNQ--.63169S2;
	Wed, 30 Dec 2026 16:18:47 +0800 (CST)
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
Subject: [PATCH v3 0/2] ASoC: qcom: SM8250/Y700 capture and playback fixes
Date: Wed, 30 Dec 2026 16:18:46 +0800
Message-ID: <179861872626.9388.4041115127084787641@163.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CM-TRANSID: PCgvCgA3O3dmvjRrquIFNQ--.63169S2
X-Coremail-Antispam: 1Uf129KBjvdXoW7XrykWw18uw1xAFyfZry7KFg_yoWfCrgE9w
	sFga4UK34xtrZxJw4UJr13XFya934UuFnFyrsIqr4xZF9xG3y5WasFyF1fGw48Xa92yFWS
	qr95J3W2vwsIvjkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
	9fnUUvcSsGvfC2KfnxnUUI43ZEXa7IUnfhL5UUUUU==
X-CM-SenderInfo: pulyv2p2kr3jqqqqqiywtou0bp/xtbC6wewtGs0vmcwlgAA3I
X-MailFrom: riverzhou2000@163.com
X-Mailman-Rule-Hits: nonmember-moderation
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; header-match-alsa-devel.alsa-project.org-0;
 header-match-alsa-devel.alsa-project.org-1; emergency; member-moderation
Message-ID-Hash: NDHH57L5DTBLOIXT6Z4PT35OCBIVXXKM
X-Message-ID-Hash: NDHH57L5DTBLOIXT6Z4PT35OCBIVXXKM
X-Mailman-Approved-At: Wed, 30 Dec 2026 16:32:02 +0000
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: "Alsa-devel mailing list for ALSA developers -
 http://www.alsa-project.org" <alsa-devel.alsa-project.org>
Archived-At: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/NDHH57L5DTBLOIXT6Z4PT35OCBIVXXKM/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>

This is v3 of the qcom-only part of the audio series. The cs35l45 codec
change is being handled separately with David Rhodes and is not included
here.

Changes since v2:
- Drop the q6asm S32_LE capture patch. Current linux-next already fixes
  24-bit capture with S24_3LE and maps S32_LE to 32-bit samples.
- Rebase the 96 kHz capture patch onto current linux-next and update both
  the q6asm capture DAI rates and the snd_pcm_hardware rates/rate_max.
- Keep the SM8250 playback 48 kHz cap; its complete commit message is now
  included in the email body (the v2 email lost it).

Both patches apply in order to current linux-next and pass checkpatch
--strict. Tested on the Lenovo Legion Y700 Gen1 (TB-9707F, SM8250-AC)
with Linux 7.3.11 and the corresponding board support.

River Zhou (2):
  ASoC: qcom: q6asm: allow 96 kHz capture
  ASoC: qcom: sm8250: cap Y700 playback to 48kHz for CS35L45 protection DSP
---

