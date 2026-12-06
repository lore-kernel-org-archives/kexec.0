Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA857606A321
	for <kexec@archiver.kernel.org>; Sun,  6 Dec 2026 14:03:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=C5bA58/e;
	dkim=pass (2048-bit key, unprotected) header.d=lists.scylladb.com header.i=@lists.scylladb.com header.a=rsa-sha256 header.s=google header.b=XfooVWmk
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=9KEokEE5Z642MCic05Fz/U4TWPcGZLEvR3IMTy6k0QU=; b=C5bA58/esFTXry8Eq7jDpuBYoP
	cVmM/GFtqsGJMMXLahzgp/8P8HkH4ipQacLUuGRDx9xWUtXLhXmgs6YonBIX/O720ymZgq0vUnHm8
	HvjM477gCCxrvsWR6Ga/jpPz0TebR3POsKR6exB89uzCySPmy9GcyGoD6D2dzSCstt4prjZ2bPIzF
	B9b+wMVLaBBDUr+sO0Nud/TCb8RvBqbcRpYbCs1jixwfbwOsBG1yUJZqXQdkRkPMwxq66YoAs1YY3
	ECsqjA9qIJG4lf6scfGHZr+hAPs5jKjDbz5vRO2r4tfjvjkICn3DfdKnvFXDzHMWuKkrXL3ge4rAf
	IqzPw2PQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaCqF-00000003dsO-0gaw;
	Sun, 06 Dec 2026 14:03:51 +0000
Received: from mail-wr1-x434.google.com ([2a00:1450:4864:20::434])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaCqB-00000003drR-3jF5
	for kexec@lists.infradead.org;
	Sun, 06 Dec 2026 14:03:49 +0000
Received: by mail-wr1-x434.google.com with SMTP id ffacd0b85a97d-491f34b4e0fso1004203f8f.2
        for <kexec@lists.infradead.org>; Sun, 06 Dec 2026 06:03:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=lists.scylladb.com; s=google; t=1796565826; x=1797170626; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=9KEokEE5Z642MCic05Fz/U4TWPcGZLEvR3IMTy6k0QU=;
        b=XfooVWmk9ErTQnkTl8vVffy19mX10uLnxb0YnzUf9KIqlgyrO4dXd2X94vE/0Ju4wJ
         /Bsup3h08donDQgjLczAaRMyWDq/aRn5kmsNi5mjmIvxw+T/KyIZNn7wzSvmaHoKomRr
         8lNkUt+TK4vhvpYuEkS38rZAAl5uPg+eEelBycOIUYyqh99bWVtMqNn/s0wmvAt6kIQH
         gHq6a5urK67moqrhYBVbLbXxl7Q0rxsTezZ5s6yF/3ZSWEGOQH3OAgi0nxCJZbWSY7s7
         lNWEHv0915oASYrvi/IRqhyCLxjWf6FV1iq6OEy8War4QNnn0e3FXbbEIlPI6hCfOAmc
         QLfg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796565826; x=1797170626;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9KEokEE5Z642MCic05Fz/U4TWPcGZLEvR3IMTy6k0QU=;
        b=ChkOM2CyEY7wIv/6MPs5GK6D5tAPWUoMEdjbT/lhBJMBgUtaly9+e35FVcwI0ZZ38q
         1Poz901pnXosFY8Tr/6hCV6aDzpSZU4XVG12cyd3IhuQBazBu4VFuftfiOpV9WtpAQzo
         Pa9Qw+C1slm39W4o21vOb9+2429Y9akpx4sWo7fWxPPqcLDHDhoBfXON0s7HNbKlbCK/
         idyua2Yge20fHPtFmOqjdvCfgIuIun1WfrjUfrA5eIHZFCjMV/tjje1T9rg82tdAU7HP
         VxYlQwDDAiyj1Z9tjtX5fdZbbJiRirZq7EXPKyinNrs7M8yHLnXqlLbiJnCDRkHOko2w
         Ivsw==
X-Forwarded-Encrypted: i=1; AL+hErE26FhIkJ95CW0Ei3E/nwIex6HCplQLrJaD3w3Ys4w7BZDUf22NhsV1HsvoE15wPYqu3tlrbw==@lists.infradead.org
X-Gm-Message-State: APuU4Z/CKKw9QIeNrO2NpEo5Qj9pQRR+BbHYmqa38o5HJcdsy9j3Q0Go
	w+J46/npIsYHTjUkQK0cSdFYt37zzzf4wESEoBC1RrgRVRETKMAbIECKu1l/Pi/R+42gEVtgYYj
	PkGH+
X-Gm-Gg: AZFdTZdRToTrTEEl3nvpHW4IBB7CLlHwKjqfMaccHD7XPClvzPSpMXQNKZinJikQTa2
	Ys2whXiMGVP0hHsGHwPJu6Dhyp9TB5vxGAdEXj6P7GbPs5qcOptv60tKfxk41uis0HFOyznUjE5
	khkQ7IU5meanXtzN1l0Y0E5fM8poNDSUA+HHnt3pmlIdwDvHgfdFYfT/KqdEaGnauBcq/U7pQGd
	qk839By55uDuX6v9oe0+/Y2JaGy9jlIagq98tPdlpMJsi2IvJQuiG9U04ljihw9PQhdsSx6RYKG
	iYol2+JDjzdxzBmJfIFMNaRMTUQzPc2FSV3GhCM8MQDY58Grkw7beBMeI71sdQ0phtyEAR31W6h
	7mOWKL8bCoHXTQBART+4bzYtaJ6+OPiwwKEwg3p1kWcaIjCcwzHqcDk+hR1Osj8VD3DSi0GYXtl
	iBMKpscbvRzu0i2eEoJpvLIOTh6SX/+s8PWgKQEhKa+2ScqAL1UWLmxxlnp9ly1Kg7/MqtEVHKn
	fn1zy+ufh+zk7zNdatACiQ2JdBdajCGpQdCBwuDWX4HekHTE4H/x8c/iYmF5P3hljZ2vEFuE13d
	u42txG6PR7REOQyvw1lfQbobrt3kPkIXPfBqfV8KhCHUNvsFEVFXGs1yaewXuAqZzdj/5fHIa1T
	d1dc=
X-Received: by 2002:a05:600c:3556:b0:4a2:e0c:2b0a with SMTP id 5b1f17b1804b1-4bbeb8cb001mr159647335e9.16.1796565825696;
        Sun, 06 Dec 2026 06:03:45 -0800 (PST)
Received: from avi.scylladb.com ([2a09:bac6:3a92:194b::285:a])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe00792dasm319992815e9.5.2026.12.06.06.03.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 06:03:45 -0800 (PST)
From: Avi Kivity <avi@lists.scylladb.com>
To: linux-mm@kvack.org,
	kexec@lists.infradead.org,
	Alexander Graf <graf@amazon.com>,
	Pratyush Yadav <pratyush@kernel.org>,
	Pasha Tatashin <pasha.tatashin@soleen.com>,
	Mike Rapoport <rppt@kernel.org>
Cc: Avi Kivity <avi@scylladb.com>
Subject: [PATCH v1 0/2] kho: allow disabling at runtime
Date: Sun,  6 Dec 2026 16:00:39 +0200
Message-ID: <20261206140340.169986-1-avi@lists.scylladb.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261206_060347_956965_67512AD7 
X-CRM114-Status: UNSURE (   7.64  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -2.0 (--)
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
X-Spam-Status: No, score=-14.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Avi Kivity <avi@scylladb.com>

KHO requires a bunch of memory to be migrateable. This conflicts with
applications that preallocate and mlock the majority of system memory;
they may start, but any reserve they leave for the kernel will be
shared with this reserved movable memory, and OOM will not be far away.

Since distributions are moving to default KHO to enabled, add a way
to back off without resorting to a lengthy system restart.

Avi Kivity (2):
  mm/page_alloc: add release_cma_pageblocks()
  kho: allow disabling KHO at runtime

 Documentation/ABI/testing/sysfs-kernel-kho    |  12 ++
 .../admin-guide/kernel-parameters.txt         |   2 +
 MAINTAINERS                                   |   1 +
 kernel/liveupdate/kexec_handover.c            | 125 +++++++++++++++++-
 mm/mm_init.h                                  |   1 +
 mm/page_alloc.c                               |  69 ++++++++++
 6 files changed, 206 insertions(+), 4 deletions(-)
 create mode 100644 Documentation/ABI/testing/sysfs-kernel-kho

-- 
2.56.1


