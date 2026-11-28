Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F84F606A31C
	for <kexec@archiver.kernel.org>; Sat, 28 Nov 2026 22:01:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ralXDywO;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gzEspCTy
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=QXREmxgDC0Vns+sVsQWabCvCAMBuTBsUNXF77uvCW9Q=; b=ralXDywO+KFnXuwWYA81X4i/PY
	ca0AtK1l3UTdM5WfwlG/oVRXiEVZZbL9fZtpDSGkUyDl3pR94+9dVhdUVTH5dw6Du21QFgYWIT/SN
	CqnpBUSqVkv6XKaCJ56wpTWICnRcA6OEpaSHfCGXyO5sCK8rZ3w3YCkt4KBSENJVfDA71RQ2XjDlJ
	nN3LlvA+ErRZpyGjdPn6u7Y6aB4sI8vdhSF9TwpeFXdtBiNFujFvdud8rmI641otgbayA7v+zuFst
	uqh9pgSEl4S6FlOizOYzqzFfDITmKnsfC/uQTmCbzhJBevZm6QR0g1gTfZimcy69J1c6rVmE+qQTd
	9C13cwrQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXQUM-00000001DvD-3mOB;
	Sat, 28 Nov 2026 22:01:46 +0000
Received: from mail-wm1-x335.google.com ([2a00:1450:4864:20::335])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXQUJ-00000001Dus-0Ooi
	for kexec@lists.infradead.org;
	Sat, 28 Nov 2026 22:01:44 +0000
Received: by mail-wm1-x335.google.com with SMTP id 5b1f17b1804b1-4bb6057b333so44949825e9.3
        for <kexec@lists.infradead.org>; Sat, 28 Nov 2026 14:01:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795903300; x=1796508100; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QXREmxgDC0Vns+sVsQWabCvCAMBuTBsUNXF77uvCW9Q=;
        b=gzEspCTy4L1prJNSgyXj9DJ/7GT/jy7yrEtUAI/IrGrLPTP1omjtSu8Jofp1kdcomK
         ohDAVUkqjlErF3Uu2tRI72TUPfanAn4xVYOXwwkq7TjMDvh4+SJqa73Ydu3YS+Bv5j2s
         qzbO8hhxlEzqOc3Oqq/NHEKJlWb4I8/1L2RuLNTN6hpLQSucsD0ynrCAIZL0z2Rk164P
         m9RBYtHqqq/brUsA562Zl2ThvrlbMomPB9nBIjaujDrXDM6QEr5TgTIilZUajgq0oEdK
         x/aR7IFK35bC8ITmqzgc7r4bDQVtFufBC4X3P1EZUtYCNwvO5+uNxeZc2wkgMWU+0wD+
         Hktg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795903300; x=1796508100;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=QXREmxgDC0Vns+sVsQWabCvCAMBuTBsUNXF77uvCW9Q=;
        b=wrKYSLrQLENYEdXCGvMzcGuJH1xH8nn0L6zAPANvL7XMVQ8lJMNtgUw2M42fRHMfBW
         Gc0WlJtEv8ZEaYfHJdfq/eERoXhtZq2+RMEVyZ2HJhR0hRa+uo0elYWnLjPWCtiZIWrP
         M7zFg1ydQ9znR5F+psmTlnzkJOWfdRUh0gtYJbEx4sNy++5ipH+oTqer0zw1sY431rUd
         OPNYh0GI7CA/Nq5wcc6w5of1HA0bQPBiW66beWgi6Lcs5f8p/h712ZyCm5+ArlWZ2BY+
         BgbRPnOTTnHcQR5Zen9KSOM61eKZnidVTDVPOIrNykNvsu8EMqAR6Qp7+3KEpit7QRo+
         43lQ==
X-Forwarded-Encrypted: i=1; AL+hErE4AT0AoUC3kZnWfA7rW0xSNdU1X2iA4KC3pxjvie/kEOhawkGr6YBVaC4zJvLxHZqWQaYElQ==@lists.infradead.org
X-Gm-Message-State: APuU4Z+UpyJUMKe3j3H2tvLAKFV2oqhxD6rJqTcTkl4F1gOlVy11zBMy
	O18182tsjI1YfR1Ss1C+3IhTUBqtdta0pBREJ1LfDL0LOBAm0yLROHDC7cKErCL0mMhxuw==
X-Gm-Gg: AZFdTZfCLtj9p0I8T1p+O8Js217vqk7QlVpdZs/Zic9BY1TTznKFF08aDTFNXVAkHhO
	DTrmAaczBSyzITFHGv6XVpQ44z/wAOO9vJQkLLJl94rOXjWvKcTeKEMN2OPt0AZ8Ii7zpYjoKs3
	6aGbBCFvsfqb+MPQBIevdRY0Yvlhyk7Say/r0XfOmfNRHoHaFPG5UmoDzowIDpTn650n5T/Qlqy
	JGKJQUAANUgpfO4fALmGs5DGBbz5fdiv4KmKK1Bf6ZOUiPMJBhqxF/q/guHN0l25nS4uYmjjfqI
	z7qOi3mt4K0LfSo+2ogO0zxb3QR9V3D2USvDD+I9jlJxvuuKgKKX1exXHvs0jfhMHYFZr8ROva8
	GSono/lU3voUHz8NAiy3sSiJ7fr0h18ZC0BozM7QhZF3jV2nJ21g/NGPTPjSznJ1nFbydmaNd3F
	vHo8QWDsi2V1r0AjOZuJmSn6h52ptCqZ1HU69DOG3Yl0bTQH8bdcFL5r4ObY2gCXEyTYE+cCkok
	CkmQAzLi9dh9aeqm9pW6ViLVw1/rUjqEOR0WkIHzVEiSZHTFjxmuLIDn3njt6r+XIT4gj7Qq33m
	TXo5BU9hBrQRfdNx5CRrObrXmDq2aC1WIKoR26ZMiYS/bEkV20DjmzlUYcPE9eN82fcIW2MloWc
	HtGM2hICNH9Cj7j53MGY+IsgKubAOow==
X-Received: by 2002:a05:600c:4e0b:b0:4bb:6f45:2a79 with SMTP id 5b1f17b1804b1-4bb88817920mr618432325e9.22.1795903300132;
        Sat, 28 Nov 2026 14:01:40 -0800 (PST)
Received: from kutay-VMware-Virtual-Platform ([95.70.192.194])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbc184d8dcsm1197545e9.1.2026.11.28.14.01.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 14:01:39 -0800 (PST)
From: =?UTF-8?q?Nevzat=20Kutay=20Aydo=C4=9Fdu?= <kutaynevzat2006@gmail.com>
To: pasha.tatashin@soleen.com,
	rppt@kernel.org,
	pratyush@kernel.org
Cc: shuah@kernel.org,
	kexec@lists.infradead.org,
	linux-kselftest@vger.kernel.org,
	=?UTF-8?q?Nevzat=20Kutay=20Aydo=C4=9Fdu?= <kutaynevzat2006@gmail.com>
Subject: [PATCH] selftests/liveupdate: return KSFT_SKIP when all VM tests are skipped
Date: Sun, 29 Nov 2026 01:01:30 +0300
Message-ID: <20261128220130.14164-1-kutaynevzat2006@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261128_140143_175585_1B3993FE 
X-CRM114-Status: UNSURE (   8.95  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -1.8 (-)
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When all Live Update VM tests are skipped, run-vmtests.sh reports zero
passes and zero failures but exits with status 0. Callers that rely on
the exit status can mistake a skipped run for a successful one.

Return KSFT_SKIP (4) when all tests are skipped. Keep returning 1 if
any test fails and 0 if at least one test passes and none fail.

Fixes: 89dd1421c554 ("selftests/liveupdate: add end to end test infrastructure and scripts")

Signed-off-by: Nevzat Kutay Aydoğdu <kutaynevzat2006@gmail.com>
---
 tools/testing/selftests/liveupdate/run-vmtests.sh | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/tools/testing/selftests/liveupdate/run-vmtests.sh b/tools/testing/selftests/liveupdate/run-vmtests.sh
index d656ce58c5a7..574dee7b08ce 100755
--- a/tools/testing/selftests/liveupdate/run-vmtests.sh
+++ b/tools/testing/selftests/liveupdate/run-vmtests.sh
@@ -91,7 +91,14 @@ function main() {
 		echo "Logs: $output_dir"
 	fi
 
-	exit $((failed != 0))
+	if (( failed > 0 )); then
+		exit 1
+	fi
+
+	if (( passed == 0 && skipped > 0 )); then
+		exit 4
+	fi
+
 }
 
 main "$@"
-- 
2.53.0


