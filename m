Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6DE8F606A31F
	for <alsa-devel@archiver.kernel.org>; Mon,  7 Dec 2026 12:59:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=beHT5NUq;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eqGbwcew
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id B2D356023E;
	Mon,  7 Dec 2026 13:59:10 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz B2D356023E
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1796648360;
	bh=QZwXcE/NHQkNaKVF/c0cMOOIXfNq1JRMPmt0hmnOGgM=;
	h=From:To:Cc:Subject:Date:List-Id:List-Archive:List-Help:List-Owner:
	 List-Post:List-Subscribe:List-Unsubscribe:From;
	b=beHT5NUqagTITNBXUiy1gXKqDEFyqOonuLwJ8m9dfQO8r/UiExBkqCmOlo/Xn8CG8
	 UrhIbXQJOOSuDIwlo18rDDfjhy+sYeMQ40h+QOO+jOOrMxE1l0EBDJl3GPwldKbW2N
	 80IJakm+s9kx6tOr4cj+DvI8NaPMT5J1+QR4RP64=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 73070F805FE; Mon,  7 Dec 2026 13:58:46 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id 1B783F805FE;
	Mon,  7 Dec 2026 13:58:46 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id EC19FF805A8; Mon,  7 Dec 2026 13:58:39 +0100 (CET)
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Spam-Level: 
X-Spam-Status: No, score=-14.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
Authentication-Results: alsa1.perex.cz; arc=none smtp.remote-ip=172.105.4.254
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1796648319;
	b=ZNJG/9/I4D2yKq11dLkESboFnq1nN4xBN36D7MGX/tQTv2MncYTvMHkgG1qkCdo3leJj
	 tOP9gUfP+o666AgonLlvLCWfqE+b9N5rge+phEi+HKBtYO2KpUr9FRkEIdswXSg11Nied
	 tpscpfX+filRv56zNlydNyXrcOk8EXA3RxeqQ7jRWeFw0gKPCq7Mi85g40flAvlHevjyy
	 BZZbEax1nC61lsIEkBKbCp/sTZ6Hl8zW4Nr4mm+LMLAkbTMrNvEMOFvqA0BA3bFiyCl/y
	 CGnCjRiRImoH1tZ0HSUBzFGL5XPc7px0/7V9Vfv+QjJARV81mYo5DzBTaJtaR+cGQJQ==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1796648319;
	h=DKIM-Signature:From:To:Subject:Date:Message-ID:MIME-Version;
	bh=QZwXcE/NHQkNaKVF/c0cMOOIXfNq1JRMPmt0hmnOGgM=;
	b=K8gXZ+qoGOhdBwggT6rXRLjvXzQGI2v0UGjf9gib+Ha/uFFifCfrjNXifta2tzeTY+wM
	 q1CYdAW2dwSr6MA8Vb/q9SWxfjWeSMy37KOXgjLcIJlaVL33UtlXh81C062klJMOgqmTP
	 H2POkiIoymCjBaBdxmXyIvQ/Tc22U/S83dxsY1shao9qTHzEkzhhXmr5RgRwXd407pOB/
	 liHtH4YaRluliIm+p8dr6KssPQxLF5e93nvIic2BxKj0wbDFyszPq2AqpvFFraddEoWEX
	 sTj484q0mBdas9XFwTU50ck87QFguC64i6YEVXn2lXwkILenmlw2kEjoQuNtm8/QiPA==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=eqGbwcew;
	arc=none smtp.remote-ip=172.105.4.254
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits))
	(No client certificate requested)
	by alsa1.perex.cz (Postfix) with ESMTPS id D86CAF800E4;
	Mon,  7 Dec 2026 13:58:36 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz D86CAF800E4
Authentication-Results: alsa1.perex.cz;
	dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=eqGbwcew
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 2FCAF61264;
	Mon,  7 Dec 2026 12:58:34 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A5B981F00936;
	Mon,  7 Dec 2026 12:58:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796648313;
	bh=rtxnpAK8fKe1y2PBxEoSvkhqW48QrtNbqAcUnnDeuMw=;
	h=From:To:Cc:Subject:Date;
	b=eqGbwcewUps7RkzzhDnJM4KQ8nkvVr3DfPgyG3ysEBs6WH237WkaLVlJ+ndp9usf/
	 9zCOv50bkue7gGhsuKhYgt4RueUbvwxap/sKJgwNgYD03GAAnOqWjBms2q9vttcdDl
	 l16N5ODfrOsc2wrJMYOvinQSzk3HRjxRfHCWTjf4amKDPhDVdHSkD0nAu3MQ2EV9qS
	 wFsR6ZhJX81B8oT1NRCwefSqUH7sJsOgBUHW4149G8o5/l+yWu2Q+mgH1Dt/4npjSC
	 IPf3r7Ws8DBlE7zFvSlFUZPW42NV7MsNbuIk41MJrByHo7dLxsuCpepdRK69TFz/Yr
	 tP37lqXI6Uhdg==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org
Cc: linux-kernel@vger.kernel.org,
	Abramo Bagnara <abramo@alsa-project.org>,
	Benny <benny@hostmobility.com>,
	Cen Zhang <zzzccc427@gmail.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jaroslav Kysela <perex@perex.cz>,
	linux-sound@vger.kernel.org,
	Mark Brown <broonie@kernel.org>,
	report to <alsa-devel@alsa-project.org>,
	Rob Hooft <hooft@chem.ruu.nl>,
	Takashi Iwai <tiwai@suse.com>,
	Uros Bizjak <uros@kss-loka.si>,
	Wesley Cheng <quic_wcheng@quicinc.com>
Subject: [PATCH 0/9] ALSA: Fix 9 critical bugs across usb-audio/qcom, opl3,
 and cs46xx
Date: Mon,  7 Dec 2026 12:57:30 +0000
Message-ID: <20261207125829.3434236-1-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID-Hash: XYH46OIBARYQNDWKGBGQX746LPL5VUCP
X-Message-ID-Hash: XYH46OIBARYQNDWKGBGQX746LPL5VUCP
X-MailFrom: lee@kernel.org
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
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/XYH46OIBARYQNDWKGBGQX746LPL5VUCP/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>

These issues were reported by Sashiko.

This series addresses nine critical issues across Qualcomm USB audio
offload, OPL3, and CS46xx, grouped by driver.  The fixes cover QMI
handler termination and probe/remove ordering, QMI error unwinding,
multi-interface offload teardown, OPL3 4-op voice bounds and patch
table locking, and CS46xx DSP download bounds, module loading, and
capture hardware parameter validation.

Cc: Abramo Bagnara <abramo@alsa-project.org>
Cc: Benny <benny@hostmobility.com>
Cc: Cen Zhang <zzzccc427@gmail.com>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Jaroslav Kysela <perex@perex.cz>
Cc: linux-sound@vger.kernel.org
Cc: Mark Brown <broonie@kernel.org>
Cc: report to <alsa-devel@alsa-project.org>
Cc: Rob Hooft <hooft@chem.ruu.nl>
Cc: Takashi Iwai <tiwai@suse.com>
Cc: Uros Bizjak <uros@kss-loka.si>
Cc: Wesley Cheng <quic_wcheng@quicinc.com>

Lee Jones (9):
  ALSA: usb-audio: qcom: Terminate QMI message handler table
  ALSA: usb-audio: qcom: Fix QMI initialisation and teardown ordering
  ALSA: usb-audio: qcom: Fix error unwind in prepare_qmi_response()
  ALSA: usb-audio: qcom: Force final offload teardown on auxiliary
    remove
  ALSA: opl3: Reject 4-op voices beyond paired range in
    snd_opl3_note_on()
  ALSA: opl3: Synchronise patch table updates with voice_lock
  ALSA: cs46xx: Validate bank and range in DSP download helpers
  ALSA: cs46xx: Check shadow_and_reallocate_code() error in module load
  ALSA: cs46xx: Validate capture hw_params before binding hw_buf

 sound/drivers/opl3/opl3_lib.c     |  3 ++
 sound/drivers/opl3/opl3_midi.c    |  3 ++
 sound/drivers/opl3/opl3_seq.c     |  2 -
 sound/drivers/opl3/opl3_synth.c   | 36 ++++++++++---
 sound/pci/cs46xx/cs46xx_lib.c     | 33 ++++++++----
 sound/pci/cs46xx/dsp_spos.c       |  6 ++-
 sound/usb/qcom/qc_audio_offload.c | 89 +++++++++++++++++++------------
 7 files changed, 118 insertions(+), 54 deletions(-)

-- 
2.56.1.915.g69d5ec7298-goog

