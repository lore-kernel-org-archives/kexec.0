Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C47E606A682
	for <kexec@archiver.kernel.org>; Sat, 28 Nov 2026 18:27:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=GvAFwNR8;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=uUVmeTaE
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:MIME-Version:Cc
	:To:Subject:From:References:In-Reply-To:Message-ID:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=ji8YvKUnqc3QlN3IMEkRMM13/1cufKSw6J6/E2JLJ8g=; b=GvAFwNR8T4pfpGfnAguuYqg9kl
	+C9v2q6CcPkCQrS4+aggr8Tdz5/BLASpfaQwkTdwJAsywv+HbFNdbZl4OIkyg0JIiF6bVZ5FJW8vD
	wkp4xbYmjjj1gpI5OtELjyKKiQbSvjJJTJb/ziAg/Ozox+KUCsNX9oL7H/bj5Yg5CpgAq0SL3p7Eu
	TYs2ifZilW59ng4+/VRnbg6zRAEmS1mMlfx49fmr8IFMvx43nMYycF2BcxiTLOrzKDt/74dk4xlK4
	yEqLFYHvCymnQ3mLkswCyyYq/RpNJIwmD4HYRaWhcduhMYM1KH3voQWrkGOs9xRZwUlyG1MWK3jdT
	UdqVrNSQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXN9J-0000000163o-32LP;
	Sat, 28 Nov 2026 18:27:49 +0000
Received: from mail-yw1-x112b.google.com ([2607:f8b0:4864:20::112b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXN9G-000000015zu-28Tw
	for kexec@lists.infradead.org;
	Sat, 28 Nov 2026 18:27:48 +0000
Received: by mail-yw1-x112b.google.com with SMTP id 00721157ae682-8b51389f58cso98082057b3.3
        for <kexec@lists.infradead.org>; Sat, 28 Nov 2026 10:27:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1795890465; x=1796495265; darn=lists.infradead.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ji8YvKUnqc3QlN3IMEkRMM13/1cufKSw6J6/E2JLJ8g=;
        b=uUVmeTaErJxKrLA90OUm4DLj7GZ3pYmBJdcKSR9+9ZqwQQG6H3FoP0wnNW2RVBXpxt
         9cPJy4elk6nbdwUMhal5zVeZuhBk536pduirEtpfdxc3jUHlkjL+UBqg9RaHN96QkOW+
         5aE7wLh/RX9oh+HUB60xFLZN3Y0tnVu+HAvBU=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795890465; x=1796495265;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ji8YvKUnqc3QlN3IMEkRMM13/1cufKSw6J6/E2JLJ8g=;
        b=wWueyXn9sU/eH3WqP6okPGiB3qAY0XWy84Xe0iPzvAF41qrAp1XAjVl9BuXjFJybCS
         Mx3N2jiNZFNZoldjC+FOuUJnXIe9V06ReL2kHYuoqnJrGzG+ZXY93JcDeU255dbX/1M4
         2Mu+MUH1mjSvT9IuddMQUDOv5tQA+0cdRM4SRWrR624G22LSC8ZULfmKHZ+uXVkG/fPw
         YNDlPTLXMbAJjESbAMQbJiAf+y49a02/exTPeVaAfwZcdZ4h/eoBY1hLMhgzYQWsuVN5
         w4wy4EtBw57npnQAViGPQoR44v13NMvM+mmglQVcw698+0gPQaxLVBUmLXwo3xAefGSw
         ZFVw==
X-Forwarded-Encrypted: i=1; AL+hErF4J1L1ro2EiLsM3QL5cAwOhv9tyk1aj9u3wbJAK1JzZpRFai0KRvZGJro1lz7anVPq5PhJWw==@lists.infradead.org
X-Gm-Message-State: APuU4Z8hJhJrNGIqwh6TatTeVghyQ8dlwL93RGmILlGphMpzauunf5Dr
	/WK0b1TAcdDJvlhieqC+R+T1AAzbMOIEqxr07Q59EHggS/Q/HHH+haUPsrWm2/c+E0c=
X-Gm-Gg: AZFdTZdfOJ/Fi3tV56sfgHodhr+XMeHFtag1KQrMQVqo3E6XB0JhPku4TPcHFYL9Bys
	wtwSm0LLoZJBqY5kj4UTSUvWCBCYYl/r9mhcg0b5V194ApNuhoC5Q/kN7XIULSRhYcRmvWwMaWQ
	JMruEnfwxmxZ9zxx7QoDGi1C2pFUMAu1TWz9QN+1HYTETAXplRs4THObvigPtbch4X7XlLF3laU
	0QMbM0Jj8CxCihUcS9DGNykiqKbOvFqSbBbN2BtjSha8jqTEtMI+GgPGY57GaD75ImgJD3NhezQ
	me1lNwxJWqaJojHy5lQgRliqoDC8ZRoiUVBtrRVmz37WHoEITZSm0+C91Z0UOgmKmkKUpjzTkHe
	HrhMZge91dOEbVyqdO79w9ucnjHNhqFqn0eWU+kbMUqpCu/P3XwsQ4qiQEoFsZTEjuhdWdLvBFK
	NOnUk+GjLqTbQ/lxPCn2MfRpkN1knA7wQXmimpoGPc4ir2gxCGvCnRQ5sVDwE1R1Nnw04TZBpBx
	QSJVx4+MUn0o0qTJoH85u2BdZKP4EdJZgubSB7KTciVNj1Z3cRj1k0ipsGz9KOv4CeZfZvc+Ffn
	FOgxEti0xs2Cb3696aRRmlYp7YNE+Lm1IyuyyiXsWWpWEMWYpriB+rTAAMg5ymEsMHMm0TS0wq5
	0ZCusyVwj5gYCL9NR3zThue0tHo/Zhy7jwvAn7dtYZUmdSgeRyw5zQH5LYrjqMd5F1Y4wheAgS1
	sGk1qjn6je0tyiHUrn3JOOUN+Mwqar+bFQOQ8wTnVlyl1JxUzBBvYKPJmqbzGECFegQaGqqbfhk
	7+WjmOVe7rbnAk2ZOC6hKU=
X-Received: by 2002:a05:690c:f05:b0:8b4:ddd4:d554 with SMTP id 00721157ae682-8b5204c5124mr96724677b3.65.1795890465281;
        Sat, 28 Nov 2026 10:27:45 -0800 (PST)
Received: from [172.20.0.3] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-67e6aeb61d7sm2519488d50.3.2026.11.28.10.27.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 10:27:44 -0800 (PST)
Date: Sat, 28 Nov 2026 10:27:42 -0800
Message-ID: <3a8fbe6a8642b038635df1975ec4b77094049d64.1795857773.git.chris@chrisdown.name>
In-Reply-To: <cover.1795857773.git.chris@chrisdown.name>
References: <cover.1795857773.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH v2 6/7] liveupdate: Expose the sequence number for consecutive
 live updates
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
X-CRM114-CacheID: sfid-20261128_102746_565380_296FA848 
X-CRM114-Status: GOOD (  11.28  )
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

Export LUO's live update sequence number, so that fleet monitoring can
compare hosts on their first live update with hosts that have been
through several.

We want this because some bugs, like memory corruption, may only show up
after several live updates in a row.

Signed-off-by: Chris Down <chris@chrisdown.name>
---
 Documentation/ABI/testing/sysfs-class-misc-liveupdate | 9 +++++++++
 Documentation/userspace-api/liveupdate.rst            | 1 +
 kernel/liveupdate/luo_core.c                          | 8 ++++++++
 3 files changed, 18 insertions(+)

diff --git a/Documentation/ABI/testing/sysfs-class-misc-liveupdate b/Documentation/ABI/testing/sysfs-class-misc-liveupdate
index 8c3814ee3d37..023961a42b29 100644
--- a/Documentation/ABI/testing/sysfs-class-misc-liveupdate
+++ b/Documentation/ABI/testing/sysfs-class-misc-liveupdate
@@ -24,6 +24,15 @@ Description:	read only
 		the underlying KHO handover.
 Users:		system monitoring
 
+What:		/sys/class/misc/liveupdate/incoming/liveupdate_num
+Date:		Nov 2026
+Contact:	kexec@lists.infradead.org
+Description:	read only
+		LUO sequence number passed by the previous kernel. Reads 0
+		if no LUO state was handed over, 1 after the first live
+		update in a sequence, and increments with each update.
+Users:		system monitoring
+
 What:		/sys/class/misc/liveupdate/incoming/sessions
 What:		/sys/class/misc/liveupdate/incoming/files
 Date:		Nov 2026
diff --git a/Documentation/userspace-api/liveupdate.rst b/Documentation/userspace-api/liveupdate.rst
index 39bbb91d0dd4..61c246371200 100644
--- a/Documentation/userspace-api/liveupdate.rst
+++ b/Documentation/userspace-api/liveupdate.rst
@@ -50,6 +50,7 @@ Monitoring
 
 Read ``/sys/class/misc/liveupdate/incoming/`` to monitor incoming
 sessions and file retrievals without opening ``/dev/liveupdate``.
+``liveupdate_num`` gives the LUO sequence number for the current boot.
 See Documentation/ABI/testing/sysfs-class-misc-liveupdate for the sysfs ABI.
 
 See Also
diff --git a/kernel/liveupdate/luo_core.c b/kernel/liveupdate/luo_core.c
index ba174e9aae03..3ca7b3875247 100644
--- a/kernel/liveupdate/luo_core.c
+++ b/kernel/liveupdate/luo_core.c
@@ -441,6 +441,13 @@ static ssize_t state_show(struct device *dev, struct device_attribute *attr,
 }
 static DEVICE_ATTR_RO(state);
 
+static ssize_t liveupdate_num_show(struct device *dev,
+				   struct device_attribute *attr, char *buf)
+{
+	return sysfs_emit(buf, "%llu\n", luo_global.liveupdate_num);
+}
+static DEVICE_ATTR_RO(liveupdate_num);
+
 #define LUO_INCOMING_ATTR_RO(_name)					\
 static ssize_t _name##_show(struct device *dev,				\
 			    struct device_attribute *attr, char *buf)	\
@@ -458,6 +465,7 @@ LUO_INCOMING_ATTR_RO(files_dropped);
 
 static struct attribute *luo_incoming_attrs[] = {
 	&dev_attr_state.attr,
+	&dev_attr_liveupdate_num.attr,
 	&dev_attr_sessions.attr,
 	&dev_attr_files.attr,
 	&dev_attr_files_retrieved.attr,
-- 
2.56.1


