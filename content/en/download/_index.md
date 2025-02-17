---
date: "2025-01-31T04:10:49+01:00"
draft: false
toc: false
title: "Download"
description: "Download"
layout: download-home
---

<section class="deb-distrib">
    <h1>Choose <strong>your</strong> <span id="header"></span> </h1>
    <div class="deb-distrib__cards">
		{{< download/distrib-card 
			link="debian-installation-images" 
			bg="#f2d9e3" 
			icon="ti-harddrive"
			icon-fill="#d9534f"
			header="Installation Images" 
			info="Bootable images for installing the Debian operating system. They offer a user-friendly installation experience, accommodating a wide range of hardware configurations." 
			positives="Supports various architectures, including x86 and ARM. | Tailor your installation with package selection and partitioning. | Direct access to hardware."
			negatives="" 
		>}}
		{{< download/distrib-card 
			link="debian-live" 
			bg="#f2e8d9"
			icon="ti-desktop" 
			icon-fill="#d9a89a"
			header="Debian Live" 
			info="Try Debian by booting a live system from a CD, DVD or USB key without installing any files to the computer. " 
			positives="Comes with several choice of desktop environments (GNOME, KDE, Cinnamon, e.t.c) | Great for testing and troubleshooting."
			negatives="Only available for 64-bit PC" 
		>}}
		{{< download/distrib-card 
			link="debian-cloud-images" 
			bg="#cddbee"
			icon="ti-cloud" 
			icon-fill="#5a6b82"
			header="Cloud Images" 
			info="Optimized images for cloud environments, providing a seamless experience on various cloud platforms." 
			positives="Pre-configured for cloud platforms. | Quick deployment and scaling. | Secure and efficient."
			negatives="" 
		>}}

</div>

</section>
<div class="downloads">
	<section id="debian-installation-images" class="pt-[40px] box-content">
		<div class="w-[90%] max-w-[800px] m-auto">
			<h1 class="[text-shadow:_0_-1px_-1px_rgb(127_127_127_/_40%)]"><i style="color: #d9534f" class="ti-harddrive mr-4"></i> Installation Images</h1>
			<p class="my-[1.3em] text-[18px]">Bootable images providing a user-friendly installation experience that accommodates a wide range of hardware configurations. They support various hardware architectures, including x86 and ARM.</p>
			<hr></hr>
			<a class=""><h2 class="header-link mt-[70px]">Debian Stable Release<i class="ti-link"></i></h2></a>
			<ul class="!mt-[80px] downloads-tabs install-tabs">
				<li class="download-tab install-tab">
					<a class="" href="#amd64"><strong>AMD64</strong></a>
				</li>
				<li class="download-tab install-tab">
					<a class="" href="#arm64"><strong>ARM64</strong></a>
				</li>
			</ul>
			<div class="tab-content other-arches">
				<div class="tab-pane install-pane active" id="amd64">
					<h3 class="mt-[40px] mb-[10px] text-[21px] text-[#36b] deb-font-normal">amd64 - x86_64</h3>
					<div class="m-auto flex flex-row max-w-[400px] h-[40px] text-[14px]"><a style="color: #4291bd" class="border-r border-gray-200 h-[100%] w-[50%] flex items-center justify-start"><strong>📖 Installation Manual</strong></a><a style="color: #4291bd" class="pl-6 justify-start border-l border-gray-200 h-[100%] w-[50%] flex items-center"><strong>📄 Release Notes</strong></a></div>
					<div class="download-cards my-[60px]">
						<div class="download-card">
							<a class="iso-url" href="{{< download/cd-iso-url arch="amd64" >}}"><h4>Network Installer (Packages are downloaded during installation)</h4></a>
							<div class="download-card__downloads">
								<a class="download-card__download-btn" data-size="632M"><i class="ti-download"></i></a>
								<a href="{{< download/cd-torrent-url arch="amd64" >}}">torrent</a>
								{{< download/cdimage_mirrors_dropdown id="mirrors__amd64__netinst" >}}
							</div>
						</div>
						<div class="download-card">
							<a href="{{< download/dvd-iso-url arch="amd64" >}}"><h4>Complete Offline Installation</h4></a>
							<div class="download-card__downloads">
								<a class="download-card__download-btn" data-size="3.7G"><i class="ti-download"></i></a>
								<a href="{{< download/dvd-torrent-url arch="amd64" >}}">torrent</a>
								{{< download/cdimage_mirrors_dropdown >}}
							</div>
						</div>
					</div>
				</div>
				<div class="tab-pane install-pane active" id="arm64">
					<h3 class="mt-[40px] mb-[10px] text-[21px] text-[#36b] deb-font-normal">arm64 - Apple Silicon</h3>
					<div class="m-auto flex flex-row max-w-[400px] h-[40px] text-[14px]"><a style="color: #4291bd" class="border-r border-gray-200 h-[100%] w-[50%] flex items-center justify-start"><strong>📖 Installation Manual</strong></a><a style="color: #4291bd" class="pl-6 justify-start border-l border-gray-200 h-[100%] w-[50%] flex items-center"><strong>📄 Release Notes</strong></a></div>
					<div class="download-cards my-[60px]">
						<div class="download-card">
							<a href="{{< download/cd-iso-url arch="arm64" >}}" ><h4>Network Installer (Packages are downloaded during installation)</h4></a>
							<div class="download-card__downloads">
								<a class="download-card__download-btn" data-size="632M"><i class="ti-download"></i></a>
								<a href="{{< download/cd-torrent-url arch="arm64" >}}">torrent</a>
								{{< download/cdimage_mirrors_dropdown >}}
							</div>
						</div>
						<div class="download-card">
							<a href="{{< download/dvd-iso-url arch="arm64" >}}"><h4>Complete Offline Installation</h4></a>
							<div class="download-card__downloads">
								<a class="download-card__download-btn" data-size="3.7G"><i class="ti-download"></i></a>
								<a href="{{< download/dvd-torrent-url arch="arm64" >}}">torrent</a>
								{{< download/cdimage_mirrors_dropdown >}}
							</div>
						</div>
					</div>
				</div>
			</div>
		</div>
    </section>
	<hr></hr>
	<section id="debian-live" class="pt-[40px] box-content">
		<div class="w-[90%] max-w-[800px] m-auto">
			<h1 class="[text-shadow:_0_-1px_-1px_rgb(127_127_127_/_40%)]"><i style="color: #d9a89a" class="ti-desktop mr-4"></i> Debian Live</h1>
			<p class="my-[1.3em] text-[18px]">A live install image contains a Debian system that can boot without modifying any files on the hard drive and also allows installation of Debian from the contents of the image. The live images contain the end-user-friendly Calamares Installer, a distribution-independent installer framework. This installation is currently only available for 64bit PC (amd64)</p>
			<hr></hr>
			<div class="flex flex-wrap release-tabs gap-3 w-[100%] py-[2em]">
				<div class="release-tab flex-1 bg-[#eaeaea] p-[15px]">
					<h2 class="!text-[25px] !text-[#36b] deb-font-normal !text-start">"stable" release</h2>
					<div class="mt-3 list-group">
						<div class="list-group-item">
							<a class="text-[#040404] overlay-url" title="Download Gnome live ISO for 64-bit Intel and AMD PC" href="{{< download/live-iso-url flavor="gnome">}}">Live Gnome</a>
							<div class="ml-auto">
								<a class="text-[#54313d] z-0 live-size" data-size="3.2G">
									<i class="ti-download"></i>
								</a>
							</div>
						</div>
						<div class="list-group-item">
							<a class="text-[#040404] overlay-url" title="Download Xfce live ISO for 64-bit Intel and AMD PC" href="{{< download/live-iso-url flavor="xfce">}}">Live Xfce</a>
							<div class="ml-auto">
								<a class="text-[#54313d] z-0 live-size" data-size="3.0G">
									<i class="ti-download"></i>
								</a>
							</div>
						</div>
						<div class="list-group-item">
							<a class="text-[#040404] overlay-url" title="Download KDE Live ISO for 64-bit Intel and AMD PC" href="{{< download/live-iso-url flavor="kde">}}">Live KDE</a>
							<div class="ml-auto">
								<a class="text-[#54313d] z-0 live-size" data-size="3.3G">
									<i class="ti-download"></i>
								</a>
							</div>
						</div>
						<div class="list-group-item">
							<a class="text-[#040404] overlay-url" title="Check other live ISO flavors" href="https://cdimage.debian.org/debian-cd/current-live/amd64/iso-hybrid">Other live ISO</a>
							<div class="ml-auto">
								<a class="text-[#54313d] z-0 live-size !text-end">
									<i class="ti-link"></i>
								</a>
							</div>
						</div>
						<div class="list-group-item">
							<a class="text-[#040404] overlay-url" title="Check live torrent flavors" href="https://cdimage.debian.org/debian-cd/current-live/amd64/bt-hybrid/">Live torrents</a>
							<div class="ml-auto">
								<a class="text-[#54313d] z-0 live-size !text-end">
									<i class="ti-link"></i>
								</a>
							</div>
						</div>
					</div>
				</div>
				<div class="release-tab flex-1 bg-[#eaeaea] p-[15px]">
					<h2 class="!text-[25px] !text-[#36b] deb-font-normal !text-start">"testing" release</h2>
					<div class="mt-3 list-group">
						<div class="list-group-item">
							<a class="text-[#040404] overlay-url" title="Download Gnome live ISO for 64-bit Intel and AMD PC" href="{{< download/live-iso-testing-url flavor="gnome">}}">Live Gnome</a>
							<div class="ml-auto">
								<a class="text-[#54313d] z-0 live-size" data-size="3.7G">
									<i class="ti-download"></i>
								</a>
							</div>
						</div>
						<div class="list-group-item">
							<a class="text-[#040404] overlay-url" title="Download Xfce live ISO for 64-bit Intel and AMD PC" href="{{< download/live-iso-testing-url flavor="xfce">}}">Live Xfce</a>
							<div class="ml-auto">
								<a class="text-[#54313d] z-0 live-size" data-size="3.5G">
									<i class="ti-download"></i>
								</a>
							</div>
						</div>
						<div class="list-group-item">
							<a class="text-[#040404] overlay-url" title="Download KDE Live ISO for 64-bit Intel and AMD PC" href="{{< download/live-iso-testing-url flavor="kde">}}">Live KDE</a>
							<div class="ml-auto">
								<a class="text-[#54313d] z-0 live-size" data-size="3.9G">
									<i class="ti-download"></i>
								</a>
							</div>
						</div>
						<div class="list-group-item">
							<a class="text-[#040404] overlay-url" title="Check other live ISO flavors" href="https://cdimage.debian.org/cdimage/weekly-live-builds/amd64/iso-hybrid/">Other live ISO</a>
							<div class="ml-auto">
								<a class="text-[#54313d] z-0 live-size !text-end">
									<i class="ti-link"></i>
								</a>
							</div>
						</div>
					</div>
				</div>
			</div>
		</div>
	</section>
	<hr></hr>
	<section id="debian-cloud-images" class="pt-[40px] box-content">
		<div class="w-[90%] max-w-[800px] m-auto">
			<h1 class="[text-shadow:_0_-1px_-1px_rgb(127_127_127_/_40%)]"><i style="color: #5a6b82" class="ti-cloud mr-4"></i>Cloud Images</h1>
			<p class="my-[1.3em] text-[18px]">Download Debian <strong>stable</strong> images for <strong>amd64</strong>, <strong>arm64</strong> and <strong>powerPc</strong> cloud operators</p>
			<ul class="!mt-[80px] downloads-tabs cloud-tabs">
				<li class="download-tab cloud-tab">
					<a class="" href="#cloud-amd64"><strong>AMD64</strong></a>
				</li>
				<li class="download-tab cloud-tab">
					<a class="" href="#cloud-arm64"><strong>ARM64</strong></a>
				</li>
				<li class="download-tab cloud-tab">
					<a class="" href="#cloud-powerpc"><strong>PowerPc</strong></a>
				</li>
			</ul>
			<div class="tab-content">
				<div class="cloud-pane tab-pane active" id="cloud-amd64">
					<h3 class="mt-[40px] mb-[10px] text-[21px] text-[#36b] deb-font-normal">amd64 - x86_64</h3>
					<div class="download-cards my-[60px]">
						<div class="download-card !mb-0 !rounded-b-none">
							<a class="iso-url" href="{{< download/cloud-openstack-url arch="amd64" format="qcow2" >}}">
								<p class="flex flex-wrap gap-x-5 text-[18px] text-[#040404] leading-[50px]">
									<span class="font-semibold">Debian Bookworm</span>
									<span>OpenStack</span>
									<span class="dl-format text-gray-500">qcow2</span>
								</p>
							</a>
							<div class="download-card__downloads">
								<a class="download-card__download-btn" data-size="425M"><i class="ti-download"></i></a>
							</div>
						</div>
						<div class="download-card">
							<a class="iso-url" href="{{< download/cloud-openstack-url arch="amd64" format="raw" >}}">
								<p class="flex flex-wrap gap-x-5 text-[18px] text-[#040404] leading-[50px]">
									<span class="font-semibold">Debian Bookworm</span>
									<span>OpenStack</span>
									<span class="dl-format text-gray-500">raw</span>
								</p>
							</a>
							<div class="download-card__downloads">
								<a class="download-card__download-btn" data-size="3.0G"><i class="ti-download"></i></a>
							</div>
						</div>
						<div class="download-card !mb-0 !rounded-b-none">
							<a class="iso-url" href="{{< download/cloud-qemu-url arch="amd64" format="qcow2" >}}">
								<p class="flex flex-wrap gap-x-5 text-[18px] text-[#040404] leading-[50px]">
									<span class="font-semibold">Debian Bookworm</span>
									<span>QEMU Virtual Machine</span>
									<span class="dl-format text-gray-500">qcow2</span>
								</p>
							</a>
							<div class="download-card__downloads">
								<a class="download-card__download-btn" data-size="397M"><i class="ti-download"></i></a>
							</div>
						</div>
						<div class="download-card">
							<a class="iso-url" href="{{< download/cloud-qemu-url arch="amd64" format="raw" >}}">
								<p class="flex flex-wrap gap-x-5 text-[18px] text-[#040404] leading-[50px]">
									<span class="font-semibold">Debian Bookworm</span>
									<span>QEMU VIrtual Machine</span>
									<span class="dl-format text-gray-500">raw</span>
								</p>
							</a>
							<div class="download-card__downloads">
								<a class="download-card__download-btn" data-size="3.0G"><i class="ti-download"></i></a>
							</div>
						</div>
					</div>
				</div>
				<div class="cloud-pane tab-pane active" id="cloud-arm64">
					<h3 class="mt-[40px] mb-[10px] text-[21px] text-[#36b] deb-font-normal">arm64 - Apple Silicon</h3>
					<div class="download-cards my-[60px]">
						<div class="download-card !mb-0 !rounded-b-none">
							<a class="iso-url" href="{{< download/cloud-openstack-url arch="arm64" format="qcow2" >}}">
								<p class="flex flex-wrap gap-x-5 text-[18px] text-[#040404] leading-[50px]">
									<span class="font-semibold">Debian Bookworm</span>
									<span>OpenStack</span>
									<span class="dl-format text-gray-500">qcow2</span>
								</p>
							</a>
							<div class="download-card__downloads">
								<a class="download-card__download-btn" data-size="410M"><i class="ti-download"></i></a>
							</div>
						</div>
						<div class="download-card">
							<a class="iso-url" href="{{< download/cloud-openstack-url arch="arm64" format="raw" >}}">
								<p class="flex flex-wrap gap-x-5 text-[18px] text-[#040404] leading-[50px]">
									<span class="font-semibold">Debian Bookworm</span>
									<span>OpenStack</span>
									<span class="dl-format text-gray-500">raw</span>
								</p>
							</a>
							<div class="download-card__downloads">
								<a class="download-card__download-btn" data-size="3.0G"><i class="ti-download"></i></a>
							</div>
						</div>
						<div class="download-card !mb-0 !rounded-b-none">
							<a class="iso-url" href="{{< download/cloud-qemu-url arch="arm64" format="qcow2" >}}">
								<p class="flex flex-wrap gap-x-5 text-[18px] text-[#040404] leading-[50px]">
									<span class="font-semibold">Debian Bookworm</span>
									<span>QEMU Virtual Machine</span>
									<span class="dl-format text-gray-500">qcow2</span>
								</p>
							</a>
							<div class="download-card__downloads">
								<a class="download-card__download-btn" data-size="386M"><i class="ti-download"></i></a>
							</div>
						</div>
						<div class="download-card">
							<a class="iso-url" href="{{< download/cloud-qemu-url arch="arm64" format="raw" >}}">
								<p class="flex flex-wrap gap-x-5 text-[18px] text-[#040404] leading-[50px]">
									<span class="font-semibold">Debian Bookworm</span>
									<span>QEMU VIrtual Machine</span>
									<span class="dl-format text-gray-500">raw</span>
								</p>
							</a>
							<div class="download-card__downloads">
								<a class="download-card__download-btn" data-size="3.0G"><i class="ti-download"></i></a>
							</div>
						</div>
					</div>
				</div>
				<div class="cloud-pane tab-pane active" id="cloud-powerpc">
					<h3 class="mt-[40px] mb-[10px] text-[21px] text-[#36b] deb-font-normal">64-bit Little Endian PowerPC </h3>
					<div class="download-cards my-[60px]">
						<div class="download-card !mb-0 !rounded-b-none">
							<a class="iso-url" href="{{< download/cloud-openstack-url arch="ppc64el" format="qcow2" >}}">
								<p class="flex flex-wrap gap-x-5 text-[18px] text-[#040404] leading-[50px]">
									<span class="font-semibold">Debian Bookworm</span>
									<span>OpenStack</span>
									<span class="dl-format text-gray-500">qcow2</span>
								</p>
							</a>
							<div class="download-card__downloads">
								<a class="download-card__download-btn" data-size="386M"><i class="ti-download"></i></a>
							</div>
						</div>
						<div class="download-card">
							<a class="iso-url" href="{{< download/cloud-openstack-url arch="ppc64el" format="raw" >}}">
								<p class="flex flex-wrap gap-x-5 text-[18px] text-[#040404] leading-[50px]">
									<span class="font-semibold">Debian Bookworm</span>
									<span>OpenStack</span>
									<span class="dl-format text-gray-500">raw</span>
								</p>
							</a>
							<div class="download-card__downloads">
								<a class="download-card__download-btn" data-size="3.0G"><i class="ti-download"></i></a>
							</div>
						</div>
						<div class="download-card !mb-0 !rounded-b-none">
							<a class="iso-url" href="{{< download/cloud-qemu-url arch="ppc64el" format="qcow2" >}}">
								<p class="flex flex-wrap gap-x-5 text-[18px] text-[#040404] leading-[50px]">
									<span class="font-semibold">Debian Bookworm</span>
									<span>QEMU Virtual Machine</span>
									<span class="dl-format text-gray-500">qcow2</span>
								</p>
							</a>
							<div class="download-card__downloads">
								<a class="download-card__download-btn" data-size="347M"><i class="ti-download"></i></a>
							</div>
						</div>
						<div class="download-card">
							<a class="iso-url" href="{{< download/cloud-qemu-url arch="ppc64el" format="raw" >}}">
								<p class="flex flex-wrap gap-x-5 text-[18px] text-[#040404] leading-[50px]">
									<span class="font-semibold">Debian Bookworm</span>
									<span>QEMU VIrtual Machine</span>
									<span class="dl-format text-gray-500">raw</span>
								</p>
							</a>
							<div class="download-card__downloads">
								<a class="download-card__download-btn" data-size="3.0G"><i class="ti-download"></i></a>
							</div>
						</div>
					</div>
				</div>
			</div>
		</div>
	</section>
</div>
