Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12EE4606A333
	for <alsa-devel@archiver.kernel.org>; Wed,  2 Dec 2026 10:40:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=Nse92JDF;
	dkim=pass (1024-bit key, unprotected) header.d=senarytech.com header.i=@senarytech.com header.a=rsa-sha256 header.s=default header.b=G+8bwh0J
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id 47683602B8;
	Wed,  2 Dec 2026 11:39:49 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz 47683602B8
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1796207999;
	bh=U10LzToZCkwiIRjdnDXbTckHpKgW3x+1x9KQBlfXtXw=;
	h=From:To:Cc:Subject:Date:List-Id:List-Archive:List-Help:List-Owner:
	 List-Post:List-Subscribe:List-Unsubscribe:From;
	b=Nse92JDFRbdvJ+3eakZp3QOs1F9STJcw5j1Rfh2NKfkwCP8I8ymGR02+tRzn2iSP/
	 fQw1RhQ/PvegAYm7IOPdx0EmWUDMsiciO4obWqTISLuddiUxUqJdGaSIkQde1zgQ1A
	 GMjkT9NMp/0ccKXfZ5mufUA1tdIn8Gktkq1gNlwo=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 5C271F80636; Wed,  2 Dec 2026 11:33:58 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id 2C211F897C5;
	Wed,  2 Dec 2026 11:33:58 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 7A971F804D6; Mon, 30 Nov 2026 09:12:23 +0100 (CET)
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Spam-Level: 
X-Spam-Status: No, score=-13.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
Authentication-Results: alsa1.perex.cz; arc=none smtp.remote-ip=115.236.127.57
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1796026339;
	b=Awq/oHSueoVOT32OTXV5lL/F03WBL9hSfPRHVPff1lEi5hbDLRGj7MrHpeGMoUWxbG/b
	 YMaMxW2SFjn8eb0Y/UCcEeoBrtrv09C4142Q5wAmoVkifVm5DOd5aCjZFcx0Dy/TUDFA0
	 MSRec51ZRkQSIbrnQaZ7U96S/RBzYOS0tpWrKIDuGdK5gqjCt5YbjFxbdJFB0qYqJY5eK
	 c0pVQXm3wj9qNTa6A+D5XLlgIgJ6UPbncQsbgNtjCsRPSel4sUlkwpcEm9zjaid7glBoU
	 WHc0gpeVQZP77CqDveUO2ENSR2I0oNi/VdRrbm/bVMxgA/MG/FbzJo4Q6e3KjUX9Vng==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1796026339;
	h=From:To:Subject:Date:Message-ID:MIME-Version:DKIM-Signature;
	bh=U10LzToZCkwiIRjdnDXbTckHpKgW3x+1x9KQBlfXtXw=;
	b=LxJC/fvL2ZIf6OezgI15wRxZxMyUsgHsXMlz2oax/i8EMCNIFj5fse7+ymBxiHUjoY5V
	 7ZaWVI415ai16zFz8VpeNPPLm3KcJ8ixNNML4VbSdcCSNW8BAAOCVU/xQ+IK3GZP7Imhn
	 U6pXyejyWOnC5a8TLU/tAkirsZft6Z464DTWWdtLBmdQfKW/ZoMbqoH8xTTVqpYqQAhGX
	 BnUJ3QBGwfV2nlRldw/JeIOFxDo+a2rJCVQwbOKfKd1J1ZsSMz1G32TPwb0nGd0I8Zm36
	 Rp0Okx05dRgvT1LBwv57r9Cto6IgROfZbwCAODxHjCiZahYYp2HVwSQ1ibsej00tISg==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	dkim=pass header.d=senarytech.com header.i=@senarytech.com
 header.a=rsa-sha256 header.s=default header.b=G+8bwh0J;
	arc=none smtp.remote-ip=115.236.127.57
Received: from mail-m12757.qiye.163.com (mail-m12757.qiye.163.com
 [115.236.127.57])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest
 SHA256)
	(No client certificate requested)
	by alsa1.perex.cz (Postfix) with ESMTPS id E1315F800D2
	for <alsa-devel@alsa-project.org>; Mon, 30 Nov 2026 09:12:15 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz E1315F800D2
Authentication-Results: alsa1.perex.cz;
	dkim=pass (1024-bit key,
 unprotected) header.d=senarytech.com header.i=@senarytech.com
 header.a=rsa-sha256 header.s=default header.b=G+8bwh0J
Received: from Wangqianghua.localdomain (unknown [27.38.136.176])
	by smtp.qiye.163.com (Hmail) with ESMTP id 567bf930f;
	Mon, 30 Nov 2026 16:12:09 +0800 (GMT+08:00)
From: Qianghua Wang <qianghua.wang@senarytech.com>
To: Mark Brown <broonie@kernel.org>
Cc: linux-sound@vger.kernel.org,
	alsa-devel@alsa-project.org,
	Liam Girdwood <lgirdwood@gmail.com>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	Cezary Rojewski <cezary.rojewski@intel.com>,
	Peter Ujfalusi <peter.ujfalusi@linux.intel.com>,
	Bard Liao <yung-chuan.liao@linux.intel.com>,
	Kai Vehmanen <kai.vehmanen@linux.intel.com>,
	Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>,
	bo liu <bo.liu@senarytech.com>,
	Qianghua Wang <qianghua.wang@senarytech.com>
Subject: [PATCH 0/1] ASoC: codecs: add SN622x SDCA SoundWire codec support
Date: Mon, 30 Nov 2026 16:12:09 +0800
Message-ID: <20261130081210.40316-1-qianghua.wang@senarytech.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-HM-Tid: 0aa22b82ea7409d8kunm19c11d44c488dd
X-HM-MType: 1
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkaTk9PVktCH01OSh0YSkwfHVYVFA
	kWGhdVEwETFhoSFyQUDg9ZV1kYEgtZQVlJTFVIQ1VKSE1VSkxNWVdZFhoPEhUdFFlBWU9LSFVKS0
	hKT0hMVUpLS1VKQktLWQY+
DKIM-Signature: a=rsa-sha256;
	b=G+8bwh0JvIaOeSTpwhZxY5kunBf9Bf2/7gsyIxFD2MPbjXUhxJiNRghuRK4rQTG+G6dUQ0N2z7QLFghVSK6LYhY/1AEXk8xn63BcC3rgbU35d8ELot4N/Uo37CQalxUun4tES/eQcig23T0Hm5J01vitLxST34PqBSWGIx1nYxk=;
 c=relaxed/relaxed; s=default; d=senarytech.com; v=1;
	bh=xFM3zf6fRA/iHjSTMR7rFFAdAzp9OpUmIBMwxAWh5io=;
	h=date:mime-version:subject:message-id:from;
X-MailFrom: qianghua.wang@senarytech.com
X-Mailman-Rule-Hits: nonmember-moderation
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; header-match-alsa-devel.alsa-project.org-0;
 header-match-alsa-devel.alsa-project.org-1; emergency; member-moderation
Message-ID-Hash: LVDALAMODNASRWEFTKFEHOHHCTEW3LJI
X-Message-ID-Hash: LVDALAMODNASRWEFTKFEHOHHCTEW3LJI
X-Mailman-Approved-At: Wed, 02 Dec 2026 10:32:50 +0000
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: "Alsa-devel mailing list for ALSA developers -
 http://www.alsa-project.org" <alsa-devel.alsa-project.org>
Archived-At: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/LVDALAMODNASRWEFTKFEHOHHCTEW3LJI/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>

To: Mark Brown <broonie@kernel.org>
Cc: linux-sound@vger.kernel.org,
    alsa-devel@alsa-project.org,
    Liam Girdwood <lgirdwood@gmail.com>,
    Jaroslav Kysela <perex@perex.cz>,
    Takashi Iwai <tiwai@suse.com>,
    Cezary Rojewski <cezary.rojewski@intel.com>,
    Peter Ujfalusi <peter.ujfalusi@linux.intel.com>,
    Bard Liao <yung-chuan.liao@linux.intel.com>,
    Kai Vehmanen <kai.vehmanen@linux.intel.com>,
    Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>,
    bo liu <bo.liu@senarytech.com>

This patch adds kernel support for the Senary SN6220/SN6224 family
(SN622x) on Intel SOF + SoundWire platforms.

The codec exposes speaker amplifier and DMIC capture only; headset jack
and HP/SPK routing are board-level (same product scope as the existing
SN624x SDCA driver, without UAJ).

SoundWire part_id handling matches field boards:

- SN6220: part_id 0x184c (decimal 6220) and 0x6220 (SN624x-style)
- SN6224: part_id 0x1850 (decimal 6224) and 0x6224

Panther Lake and Nova Lake ACPI tables use sof-*-dummy.tplg plus
function topologies, consistent with SN624x bring-up.

Tested on (fill in your hardware):
- Board / BIOS:
- Kernel config: CONFIG_SND_SOC_SN622X_SDCA_SDW=m,
  CONFIG_SND_SOC_INTEL_SOUNDWIRE_SOF_MACH, SND_SOC_SOF_*=y
- Playback/capture smoke test:

Signed-off-by: Qianghua Wang <qianghua.wang@senarytech.com>

Thanks,
Qianghua Wang
