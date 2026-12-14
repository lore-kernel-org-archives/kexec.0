Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1ACB1606A327
	for <kexec@archiver.kernel.org>; Mon, 14 Dec 2026 04:19:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=45OdvWyy;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Rpy9D8bi
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Message-Id:Date:References:
	In-Reply-To:Cc:To:From:Subject:Content-Transfer-Encoding:Content-Type:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=A8aw+edrewsj8FCGj+yytUABreRiH4ZbA43m3SKsqn4=; b=45OdvWyypboQOh
	TWOdyRrENscDy9nJBQNOL5g6CSJr50pccZ0cNS857m6G6oXsOgcU9xKH9iY0Yd8nOrjy0u37DI92r
	jRZRbrtbvvrUY7KJU+7K8oCBoVquyBU4fN5mCYv0jlR5XX1GcO+sVTrV2G2Aun1+ehSDt3yZ4EKR9
	H9wP/ZL0S9LoLhKOHT70FkQOXemwnYqsM1e5Q2Yd7IV09/vRfuffoWR1/zFkH8qET2g4KDux2MYgn
	Y+TjhQv5HILz9TzeAH9JQxpmE4cvK3kA3dE7swI+1voBksQsq9NLq6e7P6vJ87PhqgAHcFZkPsx1q
	wX/PGev18x5oLOJthplQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcxXB-00000006AyL-3WNC;
	Mon, 14 Dec 2026 04:19:33 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcxXA-00000006AyF-2jPY
	for kexec@lists.infradead.org;
	Mon, 14 Dec 2026 04:19:32 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 1793461273;
	Mon, 14 Dec 2026 04:19:32 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B991D1F01567;
	Mon, 14 Dec 2026 04:19:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797221971;
	bh=A8aw+edrewsj8FCGj+yytUABreRiH4ZbA43m3SKsqn4=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=Rpy9D8bibSA/atcepCqsBheiYPC339RvxnQ0nLYLwPMTRWs8Q974qd0gX8ds9uEpn
	 zKzoX2QycQIAfEJSnwGU4b4TJ7Ppcb21KEC7a3qvdzRpc5qnzFNOV7zlSR+w8Y1qip
	 VLV+2RmTLYemVzeUxxyASb7GMCw8jU9xbHhRxuzEbljfIOyEnJvT9FpiIGFYfnc7Ap
	 mmSbJZP1OGjMlbYvyTnKODsKei/COYhgCTjDhF1PzWPENzfGzT0KZV2dN/gP08Nek0
	 Ix1BUP/6sVUWfmohHllrSqelshdWE6tI1zm50VP3K7Is5DkSOhIpf81LDNL2tp+sDt
	 ffOkBMNsREFiA==
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v2 2/7] liveupdate: Make failed retrieves
 distinguishable from dropped files
From: Pasha Tatashin <tatashin@kernel.org>
To: Chris Down <chris@chrisdown.name>
Cc: Pasha Tatashin <pasha.tatashin@soleen.com>, 
 Mike Rapoport <rppt@kernel.org>, Pratyush Yadav <pratyush@kernel.org>, 
 Alexander Graf <graf@amazon.com>, Baoquan He <baoquan.he@linux.dev>, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 kexec@lists.infradead.org, linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
 linux-doc@vger.kernel.org, linux-kselftest@vger.kernel.org, 
 kernel-team@meta.com, Breno Leitao <leitao@debian.org>, 
 sashiko-bot@kernel.org, Pasha Tatashin <tatashin@kernel.org>
In-Reply-To: <796edd4ceaa5cf5a28403dab816c04c47754c4df.1795857773.git.chris@chrisdown.name>
References: <cover.1795857773.git.chris@chrisdown.name>
 <796edd4ceaa5cf5a28403dab816c04c47754c4df.1795857773.git.chris@chrisdown.name>
Date: Sun, 13 Dec 2026 23:19:28 -0500
Message-Id: <179722196802.970686.8301377917650347244.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=2739; i=tatashin@kernel.org;
 h=from:subject:message-id; bh=hgfFNF6ewE6wZ7tVDGsSGOc+jWLiWze4BO8MOSjoggw=;
 b=owEBbQKS/ZANAwAKAbt3KEzbc3reAcsmYgBrH25RnaxkZb9ZjD0jOjE2Adluh+3ainvBoK+lP
 eLUaaInb92JAjMEAAEKAB0WIQRBMaqT7LRvGvB/NmK7dyhM23N63gUCax9uUQAKCRC7dyhM23N6
 3numD/4xEh30U/9e2JRHe4yzRtBw4dIn2eApP2UprOtpIozsGHDxoD54MDrecDWPlHW7Kayvy65
 b/GBkfonq9k3+W99jfQDBRKooh823Hqqs9K7TCPH5V1i7oWzg4rxL01ze3usIDkq1jZrSYMFKHI
 Rp6QflWbKzNR+hzTsL4f75ZEembrMI6/GyohUR9mZk6QMSl9MruRTqXmw1aiFktegI2Pe9dIYwc
 Yrd18g1YvsiAQEiqq6n2hppywa13xQYZjsyjndouO0h6bW3IGnrecsapcSnJXgTcPs/bByyDoje
 de2gogkRMtOa2xyLKBM6hduSBNtZpJaJVuh1QZ1WWZSBGRpC1SzoimYXxMLfURsakpTbClgEpMr
 9YFV6n9mTVImAYp4I2TGxpsETE4bUVhgGANIWPLMEiqnXS3WcXkJQh1pGaqDcxjXxoHaE5sHfXK
 7VNyA2KQgRap1RTAas5fvBOiQZ8284G86JkyyctrNz07jHMI17VovRTJMoQfpyaFbaZ95P9Sh+N
 h+toBiLo8iK8V0Hxkr01RqHfOTzPcgnO9emJeIgUJqiT3HeJzopk4JqwLiYJcalM7mAMWmdK785
 TYgvIco7IY+fSnYKd6lAyWyfGm+nXrbtJcZQ0P8WwPeAGHcDBnQslXXU8qxlyKaN3ozd1/018UZ
 g0mAMuLRZhaP4gA==
X-Developer-Key: i=tatashin@kernel.org; a=openpgp;
 fpr=CAAAB722DD22A081F0D49F35633A6A993D43B569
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
X-Spam-Status: No, score=-20.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> At Meta, we want to use live update to upgrade hypervisors in place and
> preserve service fd stores across systemctl kexec. Our kernel rollout
> stops automatically when host health checks fail.
> 
> We need it to stop if the new kernel can't give back state that a VMM or
> service handed over. We also want to track files that userspace never
> asks for.
> 
> Today the process that tries a retrieve sees its error, but a fleet
> collector can't see that error or tell whether a session went unclaimed.
> Opening /dev/liveupdate to check would itself trigger deserialisation on
> the first open and can get in the way of the real restorer because the
> device is exclusive-open. The collector polls procfs and sysfs, so it
> needs a result it can read after the event.
> 
> Let's expose the incoming deserialisation state and aggregate session
> and file counts under /sys/class/misc/liveupdate/incoming/. A collector
> can stop the rollout on state=failed or files_failed > 0, and track
> files that were dropped or are still held. The session owner already
> knows which VM or service it belongs to, so there is no need to expose
> session names.
> 
> Signed-off-by: Chris Down <chris@chrisdown.name>
> ---
>  .../ABI/testing/sysfs-class-misc-liveupdate   | 44 ++++++++++++++++
>  Documentation/userspace-api/liveupdate.rst    |  7 +++
>  MAINTAINERS                                   |  1 +
>  kernel/liveupdate/luo_core.c                  | 50 +++++++++++++++++++
>  kernel/liveupdate/luo_file.c                  | 16 +++++-
>  kernel/liveupdate/luo_internal.h              | 34 +++++++++++++
>  kernel/liveupdate/luo_session.c               |  6 +++
>  7 files changed, 156 insertions(+), 2 deletions(-)
>  create mode 100644 Documentation/ABI/testing/sysfs-class-misc-liveupdate
>
> diff --git a/Documentation/ABI/testing/sysfs-class-misc-liveupdate b/Documentation/ABI/testing/sysfs-class-misc-liveupdate
> new file mode 100644
> index 000000000000..25e3b49d7aeb
> --- /dev/null
> +++ b/Documentation/ABI/testing/sysfs-class-misc-liveupdate
> @@ -0,0 +1,44 @@
> +What:		/sys/class/misc/liveupdate/incoming/

I would also prefer /sys/kernel/liveupdate/

> +Date:		Nov 2026
> +Contact:	kexec@lists.infradead.org
> +Description:
> +		Incoming Live Update Orchestrator (LUO) state and counters.
> +		Present when live update is enabled. Each attribute is read
> +		independently.
> +Users:		system monitoring
> +
> +What:		/sys/class/misc/liveupdate/incoming/state
> +Date:		Nov 2026
> +Contact:	kexec@lists.infradead.org

When you send the new version addressing Mike's comments, please also
use the new live update mailing list: liveupdate@lists.linux.dev.

-- 
Pasha


