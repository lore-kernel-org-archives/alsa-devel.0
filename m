Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ECDB5606A31A
	for <alsa-devel@archiver.kernel.org>; Wed,  9 Dec 2026 22:29:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=ETAC+NrA;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EGkXvkbb
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id 9C45260225;
	Wed,  9 Dec 2026 23:29:20 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz 9C45260225
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1796855370;
	bh=s7p+AUgZ+ZS6E1+l/5XmyAwaKciENJCYT+YthAem4ds=;
	h=From:To:Cc:Subject:Date:List-Id:List-Archive:List-Help:List-Owner:
	 List-Post:List-Subscribe:List-Unsubscribe:From;
	b=ETAC+NrAlZkKdrvII+sMK1TCdWY3+QcOxPbpEju631vkZx8M6QePmJTn87WEdLX0Z
	 bR8kCLfLRM6ZrAriET3BBzLmsKGqwlaiWEuUhLNn1+Qfc6o6kexfq7sFrwlSp4wykY
	 jzkhrmuXBkM0FCIvXy70jpCsZw3uHzpIHVYhV9WM=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 295C8F806A1; Wed,  9 Dec 2026 23:28:58 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id 8BDBDF806B9;
	Wed,  9 Dec 2026 23:28:58 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 774D0F805F1; Wed,  9 Dec 2026 23:28:53 +0100 (CET)
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Spam-Level: 
X-Spam-Status: No, score=-21.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,INCLUDES_PULL_REQUEST,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
Authentication-Results: alsa1.perex.cz; arc=none smtp.remote-ip=172.105.4.254
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1796855331;
	b=hmorIN9xP3Nix6/N+qCnsc/eFvhvhG87tTYVUjqdgcXXOfoJfWGSPfqjHlzRkHsRq+65
	 qAWQrf+CgnWeeCiMwI9UGOEA1y2sNjCUxKghacrOA+YqX34ToRXHWSlcOaZQgQauhxm6j
	 VVvqwKOLBbmfmNWMJBeoOxCoL8krIRZDEFWIneq8e/bU9C12IAFDdG8+XlsqU3LdOq5E/
	 leOC+HAS/yyPPQ3h7Xc8UFjwCS6Bko24RjvuCZgOlr08sJs4Osfhp5HmNs4Dbk+PnYsQb
	 c93CCpr6Wx5D6CdowwNii0bWjK/fGI9Imii2ncrtek28EovML00buGba/qDxLHBbnPw==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1796855331;
	h=DKIM-Signature:Message-ID:From:To:Subject:Date;
	bh=s7p+AUgZ+ZS6E1+l/5XmyAwaKciENJCYT+YthAem4ds=;
	b=ZoSMCsZ4ztsW3ZYFyqGvUjL9HJN7HrfxpdbmApOoA2cTnz72uRzIKCSTN8DYd68Il7qC
	 GmwkAfxt+XsfIvDV3zEmJF6pUGPrnetEuZQrmv6t/CGx4L7E+xpigbEC7DimFPlbYv5fY
	 6+ZuRtoPbW8p2sF7ZQ3w66mzy8M/XrYMq9H26qfVdsd+0nh7NvUlu4idnS2FZGH5IvmtS
	 cJWL5Xt31xgdr97pG+ueM+mn6y5EUJWkbz3p1+S0Bai5uqESf25jehaImJtoyIKmTNRUV
	 b9otmi2At/fufa7riblQ5mCHOOYPi7RljCFwLBF8EZ345soYQH1Uev56C32PHP3vMbw==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=EGkXvkbb;
	arc=none smtp.remote-ip=172.105.4.254
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest
 SHA256)
	(No client certificate requested)
	by alsa1.perex.cz (Postfix) with UTF8SMTPS id D8FF6F800B0
	for <alsa-devel@alsa-project.org>; Wed,  9 Dec 2026 23:28:49 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz D8FF6F800B0
Authentication-Results: alsa1.perex.cz;
	dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=EGkXvkbb
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with UTF8SMTP id 1BAB260AA2;
	Wed,  9 Dec 2026 22:28:47 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 4AC001F00A10;
	Wed,  9 Dec 2026 22:28:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796855326;
	bh=3NjVidvgNaXknkaxNHVXAjfJQUas3ghxM2Ar2gXlJ88=;
	h=From:To:Cc:Subject:Date;
	b=EGkXvkbb6JvfhuH+KnI+M9vtPwgBfU1mgtRpI/LDPjXJQtYGwZcDA2OJLit/syfOv
	 2gDmQcJwRSos2mXVN7nh8aEr97qxYvWKaAxWPiFMBjhadD3smhaYn8vnAaJffX1emP
	 ca77x/Fn5lxIVAqO2EMINXhfarB4SuV/6z7VTN0YA9znyyKKQ4sFiX+d/3aH7HkCT3
	 cDAmq/dWqFAQNP+mqiQqOj4yGfDOIBfvLt2ccuL4G0W6B3xypnS4MrjfpPRK8y3LBi
	 Pec0+r6mA5vn7j+dRFe2veGKmqQgP/LJcpl/qH8/5PxCb8dKgYPZ7D94N5n0FR/NbQ
	 d48IALDWTRqWA==
Message-ID: <30b6c00b7c5f70fa8f19a8b013cca2bb@kernel.org>
From: Mark Brown <broonie@kernel.org>
To: Takashi Iwai <tiwai@suse.de>
Cc: Liam Girdwood <lgirdwood@gmail.com>, linux-sound@vger.kernel.org,
 alsa-devel@alsa-project.org, Mark Brown <broonie@kernel.org>
Subject: [GIT PULL] ASoC fixes for v7.4-rc6
Date: Wed, 09 Dec 2026 22:27:45 +0000
Message-ID-Hash: VMBWLNJSTKEHI23MJCGJCVI4QJJXZ22P
X-Message-ID-Hash: VMBWLNJSTKEHI23MJCGJCVI4QJJXZ22P
X-MailFrom: broonie@kernel.org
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
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/VMBWLNJSTKEHI23MJCGJCVI4QJJXZ22P/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>
X-Archived-By: <archiver.kernel.org>

The following changes since commit 292ac9b693fa0ccb541abb54c60a8507507ce364:

  Linux 7.4-rc6 (2026-12-06 14:33:56 -0800)

are available in the Git repository at:

  https://git.kernel.org/pub/scm/linux/kernel/git/broonie/sound.git tags/asoc-fix-v7.4-rc6

for you to fetch changes up to 3bb8ef7119298ae3e24cc787d719dd79b60546e1:

  ASoC: tas2781: Fix wrong config count used in fw header parsing (2026-12-09 17:31:47 +0000)

----------------------------------------------------------------
ASoC: Fixes for v7.4

This is actually mostly quirks, though we do have a couple of bug fixes
for TAS2738 and RT712 which were causing regressions in real systems
along with some Qualcomm and TAS2781 overflow fixes.

----------------------------------------------------------------
Andrey Starostin (1):
      ASoC: amd: yc: Add DMI entry for Acer Extensa 215-23

Binye Qi (weearc) (3):
      ASoC: amd: Add ACP ACPI flag override for MECHREVO WUJIE
      ASoC: amd: Add ES9356 SoundWire support for ACP70
      ASoC: es9356: Fix jack detection on MECHREVO WUJIE

Jack Yu (1):
      ASoC: rt712-sdca: extend settling time in PLL2 clock patch

Lee Mann (2):
      ASoC: tas2783-sdw: restore the stereo split when no SDCA function data
      ASoC: tas2783-sdw: only split the stereo stream when the amps share a link

Lorenzo Golluscio (1):
      ASoC: qcom: audioreach: Fix payload_size in audioreach_shmem_set_media_format()

Mark Brown (1):
      ASoC: Add audio support for MECHREVO WUJIE 14SAG

Nguyen Minh Tien (2):
      ASoC: dt-bindings: sun4i-i2s: Add Allwinner A733 compatible
      ASoC: dt-bindings: sun50i-h6-dmic: Add Allwinner A733 compatible

Shenghao Ding (1):
      ASoC: tas2781: Fix wrong config count used in fw header parsing

 .../bindings/sound/allwinner,sun4i-a10-i2s.yaml    |  1 +
 .../bindings/sound/allwinner,sun50i-h6-dmic.yaml   |  1 +
 sound/soc/amd/acp-config.c                         |  6 +++++
 sound/soc/amd/acp/amd-acp70-acpi-match.c           | 30 ++++++++++++++++++++++
 sound/soc/amd/yc/acp6x-mach.c                      |  7 +++++
 sound/soc/codecs/es9356.c                          |  8 +++++-
 sound/soc/codecs/rt712-sdca.c                      |  9 ++++---
 sound/soc/codecs/tas2781-fmwlib.c                  |  4 +--
 sound/soc/codecs/tas2783-sdw.c                     | 27 +++++++++++++++++++
 sound/soc/qcom/qdsp6/audioreach.c                  |  8 +++---
 10 files changed, 90 insertions(+), 11 deletions(-)
