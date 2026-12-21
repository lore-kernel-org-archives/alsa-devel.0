Received: from alsa0.perex.cz (alsa0.perex.cz [77.48.224.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64D4B606A6A6
	for <alsa-devel@archiver.kernel.org>; Mon, 21 Dec 2026 18:12:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=alsa-project.org header.i=@alsa-project.org header.a=rsa-sha256 header.s=default header.b=DWTJmYdE
Received: from alsa1.perex.cz (alsa1.perex.cz [45.14.194.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by alsa0.perex.cz (Postfix) with ESMTPS id D850E60926;
	Mon, 21 Dec 2026 19:11:51 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa0.perex.cz D850E60926
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=alsa-project.org;
	s=default; t=1797876721;
	bh=A9uTvufxQRTnkwL+DBbE3YXmqs2w9twI+/vbhNBZNPE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Archive:List-Help:List-Owner:List-Post:List-Subscribe:
	 List-Unsubscribe:From;
	b=DWTJmYdEcMzArUtwE3ks5j9hBiOV+uZFPvV4yoMvCVGBV6b7H94wmYllaaBgJZZeq
	 Cmqbi7HavBQdMITHc9FgRElqXzjYOkdpLnDdDwtIgxznNJyzNykGpJKg1hbz/CtZpG
	 E0H/CfUMog6m2L11o5LOV7x0jjMwBdms3L+6aE/o=
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id 15312F89EA8; Mon, 21 Dec 2026 18:53:37 +0100 (CET)
Received: from mailman-core.alsa-project.org (mailman-core.alsa-project.org [10.254.200.10])
	by alsa1.perex.cz (Postfix) with ESMTP id 2B18EF89E9E;
	Mon, 21 Dec 2026 18:53:37 +0100 (CET)
Received: by alsa1.perex.cz (Postfix, from userid 50401)
	id BAE85F805E3; Mon, 21 Dec 2026 16:31:48 +0100 (CET)
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Spam-Level: 
X-Spam-Status: No, score=-17.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
Authentication-Results: alsa1.perex.cz; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=alsa-project.org; s=arc; a=rsa-sha256; cv=none; t=1797867106;
	b=LHPm4tQ6iteyrqiJX99L74n1KkL4goYxTfKeWBd7UFjKpjDWWa5Ytu+rJxcqKIg618xN
	 K+RugJwfwvsdQJi8XyoLdpvYS9meV/qkpp8pgM5yDk/k9qHj6VEwQB8fFPpcYMYfXJzag
	 86M8j5g9tbky3pMCnStZaog/K9y/ZTuh4CORZagCjKF/dd5YKKcxRFFJukco8Vs2lDHwG
	 nVa6qiLWi+VzujMwWolCacmvxyWus3wx2ulAM2l03RpUmUbSP6fmGkrXOsC01QAf55WzH
	 j2jWsueoGnSk6iaWa7Z4Eev7qgeyvr61mQdD0qViG/pLnwfouz5dsAk0cltCW9YONtw==
ARC-Message-Signature: i=1; d=alsa-project.org; s=arc; a=rsa-sha256;
	c=relaxed/simple; t=1797867106;
	h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=A9uTvufxQRTnkwL+DBbE3YXmqs2w9twI+/vbhNBZNPE=;
	b=BrfvvWr37wkxHQj5fdgcxNzGtvsn6Jdo4uv75SyLEzcekZvIi7uEq0sutapYuXTuojFF
	 1mmOkrl+B3oVhnhEHPCVCRtKQT/93o4VUHl8IXtVS0Nhgc3BYpSoEmGhWYuPAW4jw1+TB
	 Igsk8hrNWr4uG5VrJaAAm7g4kjLRDPQ2INSpVXoV0XII1dJWX1XD9sgA3VwcSMDLYbtKU
	 2nhMG+JK27FbD3BrMkcbts4I/yVRFLFPcCMiWUTJSpfFdb5rZ7xYF2UNMOD1KzDTqXIVP
	 zBv/LdEhgQySSFpXwdmLY0IzzL83ltuyf8mrp5gc9xKfOK4p6JBH2Q8HDigmbLq5Ieg==
ARC-Authentication-Results: i=1; alsa1.perex.cz;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com
 [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest
 SHA256)
	(No client certificate requested)
	by alsa1.perex.cz (Postfix) with ESMTPS id D86A4F805D2
	for <alsa-devel@alsa-project.org>; Mon, 21 Dec 2026 16:31:44 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 alsa1.perex.cz D86A4F805D2
Received: by mail-wm1-f51.google.com with SMTP id
 5b1f17b1804b1-4bdb24bdafbso12941985e9.0
        for <alsa-devel@alsa-project.org>;
 Mon, 21 Dec 2026 07:31:44 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797867104; x=1798471904;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=u1aoObESqiiIgHNuvUqb2SR2fge8C2nSY5QP2J9Hmr4=;
        b=dkRfKrcbIUxgHQTgvjXzpaHZULRl2HhvTr3F03RB0rF9x8VCQY3tKiSwfWBMtFlZJK
         Twbu3Imu86cwwZGs2k6YTL6pvxPJsXU8GUF09D/kZCMkmRXRRoMMfB0ftfPTesQ8pJb1
         2R9YKsOHH6KUEz18KBuy5/amwdpR/pvWgrlHUTC0lYb0gq1u2XEoPKcHpeKlyfMdciQq
         61dqtwdMDZQ+YVpptR9J0YA77oDdRhh3b4XMYSjBkndxHRJE931FEw2HXSZ6ig9PNniq
         RrkA9ZspvkGdN/82HfGaNJ4HdaKGX+Su8hKPgC0REvpXB5AqG3Qwssz8ssdD7USEt1Ga
         soyw==
X-Forwarded-Encrypted: i=1;
 AL+hErGzsCj3irwWo1Uj/19gt6hpYqYuFLkKi5m3II4GINYMwWrZQnusk+sdDMB7bKIJCZLVTi+Y+EYJnAA1@alsa-project.org
X-Gm-Message-State: AB4q+uFtoJd0GikuUfbg9EA900Jqrt2/qMQLbj2GObzv2L7EF8kk2XiA
	3JKuHMvy18dTsFiUZMn05bp6OoK4BrD8yCXmbUmQ3LInw+c+fv1chMfg
X-Gm-Gg: AZFdTZcCVKIzQZULV34T7HkvoXOo4S/J7QRx+DZ8IXuTONtVoVI+FAGC2TqxnTXBkoS
	tbYXEPYRX6t2VtbSR/sY/biB9pqea8wVEmjoawQkeMpjsJeeHMoMNNHAJFrtP2f6+jvwK0KfiA4
	V0wk4iZrwCh1H7n1HiRVrUkPVdewlSAr0cdByS2f5+KWSfy8DeJUEdhYwQcJbRPKnrdhgW5CZ98
	K4Z4OrwFkbWoa48is326B23m+2kdeWS/jCQiFIJl6PnyDEclAJvfAziqzRVvBlSryeeTVxXdfLk
	GGlK0CrYdccHQU5Bes8sFTQC7c58b+otNuo2BTVSAykJr7JVPhZMOGRjpgkTaHRU2gRG8O6de9v
	obXoWRYoHSljrUq7eHh34R0XGMpVAOc7QkNeR9/03pCqQZFeqTVfplrJIENYUgJqqE9VC7dI6Nq
	B26YUn/tcS4QtCLNTBvrj1Viu7wwietDLyTooxQOhHxo6l7Sh9DDtlHgUiz0ISz24J7elxz3x2w
	tzWDisbl+BesMXXBCwl1h6yxrD4+1N9ilacPPHoSo2CKZSP8tK6ONx6Ts2IQ5NAQFqMcdHqiQw3
	YY8bwW+kFccgB53GCOgxAIqQRurT54P+VkM4H21E6xmt1dn/1PgSPTCkKV31kWl0PMf6dMrcHWY
	DTyRT7uIqe9pdXXSmvdVpdb52WSlGXmfJIv9DYV3lGb7p2Rygi5yUQgZ5Z4cjs+/eRc6jhJG+cD
	LW+zXMZOu6H6b/ue7MV7lKxg==
X-Received: by 2002:a05:600c:4e0d:b0:4bd:b730:83b7 with SMTP id
 5b1f17b1804b1-4bdb7308528mr113434165e9.5.1797867103624;
        Mon, 21 Dec 2026 07:31:43 -0800 (PST)
Received: from cachyos.tail5c16e2.ts.net
 (2a01cb0c82caf900a186612f304bfea5.ipv6.abo.wanadoo.fr.
 [2a01:cb0c:82ca:f900:a186:612f:304b:fea5])
        by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdb5598671sm175912415e9.9.2026.12.21.07.31.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 07:31:43 -0800 (PST)
From: =?UTF-8?q?Isma=C3=AFl=20Bahloul?= <ismail@ismailbahloul.com>
To: linux-sound@vger.kernel.org
Cc: tiwai@suse.com,
	perex@perex.cz,
	linux-usb@vger.kernel.org,
	alsa-devel@alsa-project.org,
	linux-kernel@vger.kernel.org,
	corbet@lwn.net,
	skhan@linuxfoundation.org,
	rdunlap@infradead.org,
	linux-doc@vger.kernel.org,
	ismail@ismailbahloul.com,
	David Fredman <davfre@gmail.com>
Subject: [PATCH v10 5/8] ALSA: usb: babyfacepro: add S3 suspend/resume
Date: Mon, 21 Dec 2026 16:31:33 +0100
Message-ID: <20261221153136.355620-6-ismail@ismailbahloul.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221153136.355620-1-ismail@ismailbahloul.com>
References: <20261221153136.355620-1-ismail@ismailbahloul.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-MailFrom: i.bahloul01@gmail.com
X-Mailman-Rule-Hits: nonmember-moderation
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; loop;
 banned-address; header-match-alsa-devel.alsa-project.org-0;
 header-match-alsa-devel.alsa-project.org-1; emergency; member-moderation
Message-ID-Hash: LMHM3BIZXY22AUCMSR7AWMUVCDIC5SY2
X-Message-ID-Hash: LMHM3BIZXY22AUCMSR7AWMUVCDIC5SY2
X-Mailman-Approved-At: Mon, 21 Dec 2026 17:53:05 +0000
X-Mailman-Version: 3.3.10
Precedence: list
List-Id: "Alsa-devel mailing list for ALSA developers -
 http://www.alsa-project.org" <alsa-devel.alsa-project.org>
Archived-At: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/message/LMHM3BIZXY22AUCMSR7AWMUVCDIC5SY2/>
List-Archive: 
 <https://mailman.alsa-project.org/hyperkitty/list/alsa-devel@alsa-project.org/>
List-Help: <mailto:alsa-devel-request@alsa-project.org?subject=help>
List-Owner: <mailto:alsa-devel-owner@alsa-project.org>
List-Post: <mailto:alsa-devel@alsa-project.org>
List-Subscribe: <mailto:alsa-devel-join@alsa-project.org>

The device loses its registers across a system suspend.  On suspend,
move the card to D3hot, let the PCM core suspend the substreams
(applications get -ESTRPIPE and restart), then kill the session's URBs
before cancelling the stream work their handlers queue.  On resume,
re-run the cold init, replay the cached mixer state and flags, and
move the card back to D0, also when the resume fails, so that control
and PCM calls return an error instead of waiting.  A resume that
follows a device reset goes through reset_resume instead of a re-probe,
so the cached state is replayed in place.

Autosuspend stays off: the driver does not set supports_autosuspend,
so the USB core keeps the device awake while the interface is bound.

Co-developed-by: David Fredman <davfre@gmail.com>
Signed-off-by: David Fredman <davfre@gmail.com>
Signed-off-by: Ismaïl Bahloul <ismail@ismailbahloul.com>
---
 sound/usb/babyfacepro/babyfacepro.c | 96 ++++++++++++++++++++++++++---
 sound/usb/babyfacepro/babyfacepro.h |  4 +-
 2 files changed, 89 insertions(+), 11 deletions(-)

diff --git a/sound/usb/babyfacepro/babyfacepro.c b/sound/usb/babyfacepro/babyfacepro.c
index e474e56b3..2446787e8 100644
--- a/sound/usb/babyfacepro/babyfacepro.c
+++ b/sound/usb/babyfacepro/babyfacepro.c
@@ -3,7 +3,8 @@
  * RME Babyface Pro / Pro FS - proprietary-mode USB audio driver
  *
  * Core driver: USB vendor requests + cold init, interrupt-URB PCM
- * streaming, and the card lifecycle (probe/disconnect/module entry).
+ * streaming, the mixer-state replay after a resume, and
+ * the card lifecycle (probe/disconnect/PM/module entry).
  *
  * See babyfacepro.h for the shared device state and register map,
  * and babyfacepro-ctl.c for the ALSA control surface.
@@ -198,9 +199,9 @@ int bf_pitch_write(struct snd_usb_babyface *chip, int pitch)
 }
 
 /* The cold-start init (cap_coldplug.pcap), verbatim from the user-space
- * reference (protocol::streaming_init).  Run at probe, where the
- * device state is unknown; a session start does not need it (see
- * babyface_stream_start()).
+ * reference (protocol::streaming_init).  Run at probe and after resume,
+ * where the device state is unknown; a session start does not need it
+ * (see babyface_stream_start()).
  */
 int bf_cold_init(struct snd_usb_babyface *chip)
 {
@@ -267,8 +268,17 @@ int bf_cold_init(struct snd_usb_babyface *chip)
 	return 0;
 }
 
-/* Re-apply the whole cached mixer state to the device, whose registers
- * the cold init cleared.  Caller holds chip->mutex.
+/* Units probed since the module was loaded.
+ * The SELECT selection is not in the readback, and the values alsactl
+ * restores right after a probe are the ones of the last alsactl store.
+ * After a boot that is the last shutdown, the newest there is.  A later
+ * probe of the same unit (a usbfs claim released, an unbind, a replug)
+ * may follow SELECT presses made since, so bf_panel_select_put() needs
+ * to tell the two apart.
+ */
+/* Re-apply the whole cached mixer state after a resume (the device
+ * lost its registers across a system suspend - TotalMix does the same
+ * re-apply).  Caller holds chip->mutex.
  */
 int babyface_restore_state(struct snd_usb_babyface *chip)
 {
@@ -742,8 +752,9 @@ static int babyface_stream_start(struct snd_usb_babyface *chip)
 	/* A session start is what the RME Windows driver sends
 	 * (cap_audio): the trigger pair, the URBs, the arm.  The device
 	 * keeps its mixer state between sessions, so nothing is cleared
-	 * or re-applied here; the cold init runs at probe only.  The rate
-	 * is written first: hw_params only re-points the speed multiplier.
+	 * or re-applied here; the cold init runs at probe and resume
+	 * only.  The rate is written first: hw_params only re-points the
+	 * speed multiplier.
 	 */
 	ret = bf_clock_write(chip);
 	if (ret < 0)
@@ -1604,7 +1615,8 @@ static int babyface_probe(struct usb_interface *intf,
 	card->private_free = babyface_private_free;
 
 	chip->dev = usb_get_dev(dev);
-	/* USB autosuspend is untested: nothing in this driver holds a PM
+	/* USB autosuspend is untested: babyface_suspend()/_resume() don't
+	 * check PMSG_IS_AUTO, and nothing in this driver holds a PM
 	 * reference while streaming, so an autosuspend request could race
 	 * a live stream.  Disable it explicitly rather than ship an
 	 * untested code path - full autosuspend support (correct
@@ -1878,6 +1890,69 @@ static void babyface_disconnect(struct usb_interface *intf)
 	snd_card_free_when_closed(chip->card);
 }
 
+static int babyface_suspend(struct usb_interface *intf, pm_message_t message)
+{
+	struct snd_usb_babyface *chip = usb_get_intfdata(intf);
+
+	if (!chip)
+		return 0;
+	snd_power_change_state(chip->card, SNDRV_CTL_POWER_D3hot);
+	snd_pcm_suspend_all(chip->pcm);
+	/* The URB handlers queue the work: kill them first. */
+	scoped_guard(mutex, &chip->mutex) {
+		if (chip->streaming)
+			babyface_stream_kill(chip);
+	}
+	cancel_work_sync(&chip->stream_work);
+	return 0;
+}
+
+/* The register state of a resumed device.  Caller holds chip->mutex. */
+static int bf_resume_locked(struct snd_usb_babyface *chip)
+{
+	int err;
+
+	err = usb_set_interface(chip->dev, BF_IFACE, chip->alt);
+	if (err < 0)
+		return err;
+	err = bf_cold_init(chip);
+	if (err < 0)
+		return err;
+	err = babyface_restore_state(chip);
+	if (err < 0)
+		return err;
+	return bf_state_apply_flags(chip);
+}
+
+static int babyface_resume(struct usb_interface *intf)
+{
+	struct snd_usb_babyface *chip = usb_get_intfdata(intf);
+	int err;
+
+	if (!chip)
+		return 0;
+
+	/* The device lost its state across the suspend; re-run the cold
+	 * init and re-apply the cached mixer state.  Suspended PCM
+	 * substreams are woken by the core - apps get -ESTRPIPE and
+	 * restart (prepare starts a new session).
+	 *
+	 * This is also the reset_resume handler.  Some hosts reset the
+	 * device on resume; that needs nothing more than the cold init
+	 * already does here, and without the handler the USB core unbinds
+	 * and re-probes the driver instead: the card goes away, open PCMs
+	 * fail, and udev's alsactl restore then loads the mixer state
+	 * stored at the last shutdown over the current one.
+	 */
+	scoped_guard(mutex, &chip->mutex)
+		err = bf_resume_locked(chip);
+	/* Back to D0 even on an error, so a control or PCM call fails
+	 * instead of sleeping until the next resume.
+	 */
+	snd_power_change_state(chip->card, SNDRV_CTL_POWER_D0);
+	return err;
+}
+
 static const struct usb_device_id babyface_ids[] = {
 	{ USB_DEVICE(USB_VENDOR_RME, USB_PRODUCT_BABYFACE_PRO_FS) },
 	{ }
@@ -1888,6 +1963,9 @@ static struct usb_driver babyface_driver = {
 	.name = "snd-usb-babyface-pro",
 	.probe = babyface_probe,
 	.disconnect = babyface_disconnect,
+	.suspend = babyface_suspend,
+	.resume = babyface_resume,
+	.reset_resume = babyface_resume,
 	.id_table = babyface_ids,
 };
 
diff --git a/sound/usb/babyfacepro/babyfacepro.h b/sound/usb/babyfacepro/babyfacepro.h
index ab9ea2352..2f2402d4b 100644
--- a/sound/usb/babyfacepro/babyfacepro.h
+++ b/sound/usb/babyfacepro/babyfacepro.h
@@ -12,7 +12,7 @@
  * snd-usb-audio quirk.
  *
  * babyfacepro.c holds the card lifecycle, the PCM stream and the
- * mixer-state persistence across re-probes;
+ * mixer-state persistence across re-probes and resume;
  * babyfacepro-ctl.c holds the ALSA control surface - the hardware
  * mixer.
  *
@@ -387,7 +387,7 @@ void babyface_pcm_stop_both(struct snd_usb_babyface *chip, snd_pcm_state_t state
 void babyface_stream_work(struct work_struct *work);
 extern const struct snd_pcm_hw_constraint_list bf_rates_constraint;
 
-/* Mixer-state persistence across interface re-probes. */
+/* Mixer-state replay on resume. */
 int babyface_restore_state(struct snd_usb_babyface *chip);
 int bf_state_apply_flags(struct snd_usb_babyface *chip);
 
-- 
2.56.1

