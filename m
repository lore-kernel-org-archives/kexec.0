Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3FA74606A6BD
	for <kexec@archiver.kernel.org>; Sat, 28 Nov 2026 18:27:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=GHQjEbih;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=pyWbqY2v
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:MIME-Version:Cc
	:To:Subject:From:References:In-Reply-To:Message-ID:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=blzEuNqgIadr6KeAt3Je7rqRIX5fb1fdefZEWhfO2PU=; b=GHQjEbihmi1dtxzyXEASsvA2Cb
	h80ZfrE1riQiPsr8SXJmxocx+GgRGLzv3sZftuy26Hue7ktVTicUF4WcugzZcOS+PMZTmahBQU+bu
	3jWyh8r1+EiAsCM0DzlaS7C4X+1wr6tQqIzO7n6l2hIBnkjuCO5JixNntnQP27E+Xn7VDjc2ac1KY
	ZrGJm8/bivA+DiEyQRoQa5eO+YnNGkB5gAZ6GNJ55eeHXk3TZoTpso/4t/e4PRQTWJ8Bd9cidqX5K
	FIUHKlAYDOod0xCPeVLonxOmRxFbOP8bUhRgNteludTSx88DDV7+wSqClknAzT1LhLA8Tsxgo6TZF
	LQmo2ElA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXN9N-0000000168u-3gXU;
	Sat, 28 Nov 2026 18:27:53 +0000
Received: from mail-yx1-xb134.google.com ([2607:f8b0:4864:20::b134])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXN9I-00000001625-3R9u
	for kexec@lists.infradead.org;
	Sat, 28 Nov 2026 18:27:50 +0000
Received: by mail-yx1-xb134.google.com with SMTP id 956f58d0204a3-67daffde88dso5313313d50.2
        for <kexec@lists.infradead.org>; Sat, 28 Nov 2026 10:27:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1795890467; x=1796495267; darn=lists.infradead.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=blzEuNqgIadr6KeAt3Je7rqRIX5fb1fdefZEWhfO2PU=;
        b=pyWbqY2vACxVOyiJlO75ra87XnhhLAm8UZBzJGyMLz1qW7ZSU4N2m56NxyU3ByLTJN
         shlC1YIj+qifc8AmlUfadxyNp5dgynWs++wM5QLqbLCyCIN7wlaZDoL1fqA6N1lmuqMN
         EpDyqGDzurIH/sNisP47VYtYGIZmRRm77QBZM=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795890467; x=1796495267;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=blzEuNqgIadr6KeAt3Je7rqRIX5fb1fdefZEWhfO2PU=;
        b=0mdeYIALOoRSGehEneidhKhs9DYR1AsqyNmewt4BcOnGkxM7/k2f2XKhzrGEWJ6w08
         Y0TkTtn9sy9eZPTONXA03adxWdZ497FSTSAEn0wgaVipdadkQ6dP2QgHbp8ARyIBwMs/
         ac9WQNWolnKv9xSRxte//4S/xQRRtHi+eVbfvKxntwojBJFP2ap3EVb0puNhYLkhXxkH
         3vqTs5jlR4lQFQ9iBbi8shaMYTnndM+7FvONMZix292QusKwK5A6Dw6YNvpVwmskMWD4
         PFrruN+nhmTsZNEm0aUb280ANO23UugcJwSU9DMyKIOvXIa0hojn0kz1xXmyjRm1/Ipr
         MDOA==
X-Forwarded-Encrypted: i=1; AL+hErHtEHwgsZSCFBbA3x2lViL4JEatlm2DVjjouL88W3iow1253WYqG09WPpppAzgkyJfJs0umTA==@lists.infradead.org
X-Gm-Message-State: APuU4Z95NXB3fS30fPv2PvhozZVoLHsWeAX+lMVoh5ay8lpuEPQV+RPe
	MHNZKY0XvIeMQ3q7kCDOu4s3U3aavynW/rjFJLNwE51AXwjYJVjkBq1t7NL7rknLHMM=
X-Gm-Gg: AZFdTZei97Lf5aLGg0RZomNEpk2dph9ntVgDTPHZkhdopAokWwHwqLSPSV3uCUQbvU9
	b5cN6a4sSfYBwjQ2zJUwvW9prOEb4d9EQAHI7+Se0NmCHyP2lQBB52xorjw6s6U8h52EroQ1cSU
	xmtFxFOz+WC2f942D2CmkjyI1qEMQ0BvHIZZ1Vrl8ELbdQhRfsXNrXkyh2S5rom+b9N6ap/wzyW
	BBMoQwbQS8xxUOdb92CtKAecqgb//UUc5ARHwxkKvXSFyUinesvZqEpuUDjF4Ba/BFGvxyakKfG
	eyOyTReZfoufE55HqOgY1zOLzeVNAmzQi8ys+Kw727zFv5kFBzYad2IlsQ+6wqhWPDQcKm90nE0
	zStto9iNJcXrezznq2z8zSfpWh93W/G/W1lqq3qmBi7wH/1mGXDTt2IZTCaMxlHtsZvcXnqtgsa
	Hj28KUZ5XW4oCvWZDt+k0o8yitptn1Wj6gnbo002/Yde91WrqoE6S36a056jhHIXKMJBfD5a3Wg
	QS3QceT1moa9OcfjkkEBDx3i4s3Au5zQRekc9G7ibNlP07zOFCGiFCVrl9iO5UzdzU21BOHr7xF
	MRLHT3QGKFJPVuFG3HX2hIZDfYkn7VBlRzQja3GN0dZrexpkkGMe9OdQLdaq2nw0UyMExwy4M9d
	8HLx5rfqkMuvULvPDHQQO8TnmQVriFxV3wro5flkNdmKwoFqKS1zZ34iCthNFzuqlrlTiGJQdTw
	jDIpjH6U6Lvfm9gXDRVQM85X1IqpBz82yyj2lYIy+ABBNu1Kyvtymf82oetuZD9QicwG8UrWYrI
	SrwkfcXa/8WjSr6jDdc/Uc=
X-Received: by 2002:a05:690e:151c:b0:67d:b34c:9f06 with SMTP id 956f58d0204a3-67df449f814mr8018760d50.96.1795890467464;
        Sat, 28 Nov 2026 10:27:47 -0800 (PST)
Received: from [172.20.0.3] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-67e6aeb61d7sm2519526d50.3.2026.11.28.10.27.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 10:27:46 -0800 (PST)
Date: Sat, 28 Nov 2026 10:27:44 -0800
Message-ID: <768ef2de1ebf9cea6f1e43027dddaf09d901c2cf.1795857773.git.chris@chrisdown.name>
In-Reply-To: <cover.1795857773.git.chris@chrisdown.name>
References: <cover.1795857773.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH v2 7/7] selftests/liveupdate: Check handover revival, sequence
 and memory stats
To: Pasha Tatashin <pasha.tatashin@soleen.com>,
    Mike Rapoport <rppt@kernel.org>,
    Pratyush Yadav <pratyush@kernel.org>
Cc: Alexander Graf <graf@amazon.com>,
    Baoquan He <baoquan.he@linux.dev>,
    Jonathan Corbet <corbet@lwn.net>,
    Shuah Khan <skhan@linuxfoundation.org>,
    kexec@lists.infradead.org,
    linux-mm@kvack.org,
    linux-kernel@vger.kernel.org,
    linux-doc@vger.kernel.org,
    linux-kselftest@vger.kernel.org,
    kernel-team@meta.com,
    Breno Leitao <leitao@debian.org>,
    sashiko-bot@kernel.org
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261128_102748_885813_4F01D8A4 
X-CRM114-Status: GOOD (  16.79  )
X-Spam-Score: -2.1 (--)
X-BeenThere: kexec@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <kexec.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/kexec/>
List-Post: <mailto:kexec@lists.infradead.org>
List-Help: <mailto:kexec-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/kexec>,
 <mailto:kexec-request@lists.infradead.org?subject=subscribe>
Sender: "kexec" <kexec-bounces@lists.infradead.org>
X-Spam-Status: No, score=-17.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Extend the handover stats test to cover the new files. On the first
boot, kho/incoming/state should be none, liveupdate_num 0, and both KHO
sizes 0. After the kexec, the handover should be revived and
liveupdate_num should be 1.

restored_size should grow by at least a page each time a memfd is
retrieved or dropped. The memfd in the unclaimed session is retrieved
last, once everything else is done.

Signed-off-by: Chris Down <chris@chrisdown.name>
---
 .../selftests/liveupdate/luo_handover_stats.c | 74 +++++++++++++++++--
 1 file changed, 67 insertions(+), 7 deletions(-)

diff --git a/tools/testing/selftests/liveupdate/luo_handover_stats.c b/tools/testing/selftests/liveupdate/luo_handover_stats.c
index f18df79dda55..850d2fbb1dcd 100644
--- a/tools/testing/selftests/liveupdate/luo_handover_stats.c
+++ b/tools/testing/selftests/liveupdate/luo_handover_stats.c
@@ -10,6 +10,7 @@
 #include <libliveupdate.h>
 
 #define INCOMING_DIR "/sys/class/misc/liveupdate/incoming/"
+#define KHO_INCOMING_DIR "/sys/kernel/kho/incoming/"
 
 #define SESSION_CLAIMED "stats-claimed"
 #define SESSION_UNCLAIMED "stats-unclaimed"
@@ -28,13 +29,13 @@
 /* The first open starts deserialization. */
 static char state_before_open[16];
 
-static void read_incoming(const char *name, char *buf, size_t len)
+static void read_sysfs(const char *dir, const char *name, char *buf, size_t len)
 {
 	char path[128];
 	ssize_t n;
 	int fd;
 
-	snprintf(path, sizeof(path), INCOMING_DIR "%s", name);
+	snprintf(path, sizeof(path), "%s%s", dir, name);
 	fd = open(path, O_RDONLY);
 	if (fd < 0)
 		fail_exit("open %s", path);
@@ -54,6 +55,11 @@ static void read_incoming(const char *name, char *buf, size_t len)
 		buf[n - 1] = '\0';
 }
 
+static void read_incoming(const char *name, char *buf, size_t len)
+{
+	read_sysfs(INCOMING_DIR, name, buf, len);
+}
+
 static void expect_state(const char *state, const char *expected)
 {
 	if (strcmp(state, expected))
@@ -61,13 +67,13 @@ static void expect_state(const char *state, const char *expected)
 				   expected);
 }
 
-static unsigned long long read_number(const char *name)
+static unsigned long long read_number(const char *dir, const char *name)
 {
 	unsigned long long val = 0;
 	char buf[32];
 	char *p;
 
-	read_incoming(name, buf, sizeof(buf));
+	read_sysfs(dir, name, buf, sizeof(buf));
 	for (p = buf; *p >= '0' && *p <= '9'; p++) {
 		if (val > (ULLONG_MAX - (*p - '0')) / 10)
 			break;
@@ -75,19 +81,45 @@ static unsigned long long read_number(const char *name)
 	}
 	if (p == buf || *p)
 		ksft_exit_fail_msg("%s%s reads '%s', not a 64-bit unsigned number\n",
-				   INCOMING_DIR, name, buf);
+				   dir, name, buf);
 	return val;
 }
 
 static void expect_count(const char *name, unsigned long long expected)
 {
-	unsigned long long val = read_number(name);
+	unsigned long long val = read_number(INCOMING_DIR, name);
 
 	if (val != expected)
 		ksft_exit_fail_msg("%s is %llu, expected %llu\n", name, val,
 				   expected);
 }
 
+static void expect_kho_state(const char *expected)
+{
+	char state[16];
+
+	read_sysfs(KHO_INCOMING_DIR, "state", state, sizeof(state));
+	if (strcmp(state, expected))
+		ksft_exit_fail_msg("kho/incoming/state is '%s', expected '%s'\n",
+				   state, expected);
+}
+
+static unsigned long long kho_size(const char *name)
+{
+	return read_number(KHO_INCOMING_DIR, name);
+}
+
+static unsigned long long expect_more_restored(unsigned long long prev)
+{
+	unsigned long long restored = kho_size("restored_size");
+
+	if (restored < prev + getpagesize() ||
+	    restored > kho_size("preserved_size"))
+		ksft_exit_fail_msg("restored_size went from %llu to %llu\n",
+				   prev, restored);
+	return restored;
+}
+
 static void expect_counts(long retrieved, long dropped)
 {
 	char state[16];
@@ -111,6 +143,10 @@ static void run_stage_1(int luo_fd)
 	expect_state(state_before_open, "none");
 	expect_count("sessions", 0);
 	expect_count("files", 0);
+	expect_count("liveupdate_num", 0);
+	expect_kho_state("none");
+	if (kho_size("preserved_size") || kho_size("restored_size"))
+		ksft_exit_fail_msg("KHO sizes aren't 0 on a cold boot\n");
 
 	create_state_file(luo_fd, STATE_SESSION_NAME, STATE_MEMFD_TOKEN, 2);
 
@@ -144,11 +180,16 @@ static void run_stage_1(int luo_fd)
 
 static void run_stage_2(int luo_fd, int state_session_fd)
 {
-	int claimed_fd, mfd, stage;
+	int claimed_fd, unclaimed_fd, mfd, stage;
+	unsigned long long restored;
 
 	ksft_print_msg("[STAGE 2] Checking state before and after the first open...\n");
 	expect_state(state_before_open, "pending");
 	expect_counts(0, 0);
+	expect_count("liveupdate_num", 1);
+	expect_kho_state("revived");
+	if (!kho_size("preserved_size"))
+		ksft_exit_fail_msg("kho/incoming/preserved_size is 0\n");
 
 	restore_and_read_stage(state_session_fd, STATE_MEMFD_TOKEN, &stage);
 	if (stage != 2)
@@ -163,6 +204,7 @@ static void run_stage_2(int luo_fd, int state_session_fd)
 	if (claimed_fd < 0)
 		fail_exit("luo_retrieve_session for '%s'", SESSION_CLAIMED);
 
+	restored = kho_size("restored_size");
 	mfd = restore_and_verify_memfd(claimed_fd, MFD_RETRIEVED_TOKEN,
 				       MFD_RETRIEVED_DATA);
 	if (mfd < 0)
@@ -170,6 +212,7 @@ static void run_stage_2(int luo_fd, int state_session_fd)
 			  MFD_RETRIEVED_TOKEN);
 	close(mfd);
 	expect_counts(2, 0);
+	restored = expect_more_restored(restored);
 
 	ksft_print_msg("[STAGE 2] Finishing '%s'...\n", SESSION_CLAIMED);
 	if (luo_session_finish(claimed_fd) < 0)
@@ -177,6 +220,7 @@ static void run_stage_2(int luo_fd, int state_session_fd)
 	close(claimed_fd);
 
 	expect_counts(2, 1);
+	expect_more_restored(restored);
 
 	ksft_print_msg("[STAGE 2] Finishing the state session...\n");
 	if (luo_session_finish(state_session_fd) < 0)
@@ -185,6 +229,22 @@ static void run_stage_2(int luo_fd, int state_session_fd)
 
 	/* Finishing the state session must not drop anything. */
 	expect_counts(2, 1);
+	restored = kho_size("restored_size");
+
+	ksft_print_msg("[STAGE 2] Retrieving the memfd in '%s'...\n",
+		       SESSION_UNCLAIMED);
+	unclaimed_fd = luo_retrieve_session(luo_fd, SESSION_UNCLAIMED);
+	if (unclaimed_fd < 0)
+		fail_exit("luo_retrieve_session for '%s'", SESSION_UNCLAIMED);
+	mfd = restore_and_verify_memfd(unclaimed_fd, MFD_UNCLAIMED_TOKEN,
+				       MFD_UNCLAIMED_DATA);
+	if (mfd < 0)
+		fail_exit("restore_and_verify_memfd for token %#x",
+			  MFD_UNCLAIMED_TOKEN);
+	close(mfd);
+	close(unclaimed_fd);
+	expect_counts(3, 1);
+	expect_more_restored(restored);
 
 	ksft_print_msg("\n--- HANDOVER STATS TEST PASSED ---\n");
 }
-- 
2.56.1


